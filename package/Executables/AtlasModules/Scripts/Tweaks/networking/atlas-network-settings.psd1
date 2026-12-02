@{
    Name        = 'Apply Atlas Network Settings'
    Description = 'Applies the Atlas network adapter defaults through the DefaultAtlasNetwork toggle. It turns off Green Ethernet/EEE, DMA coalescing, RSC/LSO offloads, flow control, interrupt moderation, selective suspend and Wake-on-LAN on PCI adapters that expose those properties, for steadier latency and fewer link drops. That can raise idle power use on laptops.'
    Toggle      = @(
        @{ Name = 'DefaultAtlasNetwork'; State = 'Enable' }
    )
}
