SECTIONS {
	.text 0x01000000 : {
		Kernel_Base = .;
		*(.text)
	}

	.data : {
		*(.data)
	}

	.bss : {
		*(.bss)
	}
	Kernel_End = .;
}
