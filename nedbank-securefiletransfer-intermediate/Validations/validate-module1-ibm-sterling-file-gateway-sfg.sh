Import-Module Az.Compute
Import-Module Az.Accounts

$deployment_id     = $deployment_id
$resourceGroupName = $resourceGroupName
$sub_id            = $sub_id
$vmName            = "labvm-$deployment_id"

Select-AzSubscription -SubscriptionId $sub_id

$stopRetry = $false
[int]$retryCount = 0
$maxRetries = 3

do {{
    try {{
        # DRAFT VALIDATOR — module: IBM Sterling File Gateway (SFG)
        # TODO (build phase): replace the check below with real state checks for this module,
        # following the reference pattern (inline commands, retry loop, single JSON line).
        $script = @'
#!/bin/bash
set -uo pipefail
count=0
while [ $count -lt 3 ]; do
  count=$((count + 1))
  # TODO: real checks for "IBM Sterling File Gateway (SFG)" — verify the required outcome in the environment.
  ok=false
  if $ok; then
    echo '{{"Status":"Succeeded","Message":"IBM Sterling File Gateway (SFG) outcome verified."}}'
    exit 0
  fi
  sleep 10
done
echo '{{"Status":"Failed","Message":"IBM Sterling File Gateway (SFG) outcome not yet in place. Complete the required outcome on the module page and validate again."}}'
exit 0
'@
        $result = Invoke-AzVMRunCommand -ResourceGroupName $resourceGroupName -VMName $vmName -CommandId "RunShellScript" -ScriptString $script
        $vmOutput = ($result.Value[0].Message | Out-String).Trim()
        if ($vmOutput -match '"Status":"Succeeded"') {{
            $message = @{{ Status = "Succeeded"; Message = "IBM Sterling File Gateway (SFG) outcome verified." }} | ConvertTo-Json
        }} else {{
            $message = @{{ Status = "Failed"; Message = "IBM Sterling File Gateway (SFG) outcome not yet in place." }} | ConvertTo-Json
        }}
        Push-OutputBinding -Name Response -Value ([HttpResponseContext]@{{ StatusCode = [System.Net.HttpStatusCode]::OK; Body = $message }})
        $stopRetry = $true
    }}
    catch {{
        $retryCount++
        if ($retryCount -ge $maxRetries) {{
            $message = @{{ Status = "Failed"; Message = "Retry for validation process has been exhausted. Please try after sometime." }} | ConvertTo-Json
            Push-OutputBinding -Name Response -Value ([HttpResponseContext]@{{ StatusCode = [System.Net.HttpStatusCode]::OK; Body = $message }})
            $stopRetry = $true
        }}
        else {{ Start-Sleep -Seconds 10 }}
    }}
}} while (-not $stopRetry)
