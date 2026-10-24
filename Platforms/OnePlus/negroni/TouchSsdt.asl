DefinitionBlock ("TouchSsdt.aml", "SSDT", 2, "SWEET ", "NEGTOUCH", 1)
{
    Scope (\_SB)
    {
        Device (NTCH)
        {
            Name (_HID, "NEGT0001")
            Name (_UID, 0)
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x00990000, 0x00004000)
                Memory32Fixed (ReadWrite, 0x0F115000, 0x00001000)
                Memory32Fixed (ReadWrite, 0x0F110000, 0x00002000)
            })
            Method (_STA, 0, NotSerialized)
            {
                Return (0x0F)
            }
        }

        Device (NKEY)
        {
            Name (_HID, "NEGK0001")
            Name (_UID, 0)
            Method (_STA, 0, NotSerialized)
            {
                Return (0x0F)
            }
        }
    }
}
