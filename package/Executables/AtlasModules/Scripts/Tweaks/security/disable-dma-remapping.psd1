@{
    Name        = 'Disable DMA Remapping'
    Description = 'Sets DmaRemappingCompatible to 0 on every service key that already has it, so Windows stops treating those drivers as DMA-remapping compatible. Applied only when Windows Security is not kept, because this weakens Kernel DMA Protection. Needs a reboot to take effect.'
    Option      = 'defender-disable'
    OnUpgrade   = 'Once'
    Since       = '0.6.2'
    Script      = 'disable-dma-remapping.ps1'
}
