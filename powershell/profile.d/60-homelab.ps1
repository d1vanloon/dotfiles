# Reloads the Caddyfile on SCARIF
function Invoke-CaddyfileReload {
    param (
        [Parameter(Position = 0)]
        [ValidateSet("caddy", "caddy-private")]
        [string]
        $ContainerName = "caddy"
    )
    $SshTarget = switch ($ContainerName) {
        "caddy" { "root@scarif" }
        "caddy-private" { "david@rpi-3-001" }
    }
    if ($ContainerName -eq "caddy-private") {
        & ssh $SshTarget sudo systemctl reload caddy
    }
    else {
        & ssh $SshTarget docker exec $ContainerName caddy reload --config /etc/caddy/Caddyfile
    }
}
