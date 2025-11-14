# Obtener subnets con ambas etiquetas
$subnetsJson = aws ec2 describe-subnets --region us-east-1
$subnets = $subnetsJson | ConvertFrom-Json

foreach ($subnet in $subnets.Subnets) {
    $id = $subnet.SubnetId
    $tags = @{}
    foreach ($tag in $subnet.Tags) {
        $tags[$tag.Key] = $tag.Value
    }

    $hasElb = $false
    $hasInternalElb = $false

    if ($tags.ContainsKey("kubernetes.io/role/elb") -and $tags["kubernetes.io/role/elb"] -eq "1") {
        $hasElb = $true
    }
    if ($tags.ContainsKey("kubernetes.io/role/internal-elb") -and $tags["kubernetes.io/role/internal-elb"] -eq "1") {
        $hasInternalElb = $true
    }

    if ($hasElb -and $hasInternalElb) {
        Write-Output "Subnet $id tiene ambas etiquetas, eliminando la interna..."
        # Eliminar etiqueta internal-elb
        aws ec2 delete-tags --resources $id --tags Key=kubernetes.io/role/internal-elb --region us-east-1
    }
}
