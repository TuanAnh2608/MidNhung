
;CodeVisionAVR C Compiler V3.12 Advanced
;(C) Copyright 1998-2014 Pavel Haiduc, HP InfoTech s.r.l.
;http://www.hpinfotech.com

;Build configuration    : Debug
;Chip type              : ATmega128
;Program type           : Application
;Clock frequency        : 8.000000 MHz
;Memory model           : Small
;Optimize for           : Size
;(s)printf features     : int, width
;(s)scanf features      : int, width
;External RAM size      : 0
;Data Stack size        : 1024 byte(s)
;Heap size              : 0 byte(s)
;Promote 'char' to 'int': Yes
;'char' is unsigned     : Yes
;8 bit enums            : Yes
;Global 'const' stored in FLASH: Yes
;Enhanced function parameter passing: Yes
;Enhanced core instructions: On
;Automatic register allocation for global variables: On
;Smart register allocation: On

	#define _MODEL_SMALL_

	#pragma AVRPART ADMIN PART_NAME ATmega128
	#pragma AVRPART MEMORY PROG_FLASH 131072
	#pragma AVRPART MEMORY EEPROM 4096
	#pragma AVRPART MEMORY INT_SRAM SIZE 4096
	#pragma AVRPART MEMORY INT_SRAM START_ADDR 0x100

	#define CALL_SUPPORTED 1

	.LISTMAC
	.EQU UDRE=0x5
	.EQU RXC=0x7
	.EQU USR=0xB
	.EQU UDR=0xC
	.EQU SPSR=0xE
	.EQU SPDR=0xF
	.EQU EERE=0x0
	.EQU EEWE=0x1
	.EQU EEMWE=0x2
	.EQU EECR=0x1C
	.EQU EEDR=0x1D
	.EQU EEARL=0x1E
	.EQU EEARH=0x1F
	.EQU WDTCR=0x21
	.EQU MCUCR=0x35
	.EQU RAMPZ=0x3B
	.EQU SPL=0x3D
	.EQU SPH=0x3E
	.EQU SREG=0x3F
	.EQU XMCRA=0x6D
	.EQU XMCRB=0x6C

	.DEF R0X0=R0
	.DEF R0X1=R1
	.DEF R0X2=R2
	.DEF R0X3=R3
	.DEF R0X4=R4
	.DEF R0X5=R5
	.DEF R0X6=R6
	.DEF R0X7=R7
	.DEF R0X8=R8
	.DEF R0X9=R9
	.DEF R0XA=R10
	.DEF R0XB=R11
	.DEF R0XC=R12
	.DEF R0XD=R13
	.DEF R0XE=R14
	.DEF R0XF=R15
	.DEF R0X10=R16
	.DEF R0X11=R17
	.DEF R0X12=R18
	.DEF R0X13=R19
	.DEF R0X14=R20
	.DEF R0X15=R21
	.DEF R0X16=R22
	.DEF R0X17=R23
	.DEF R0X18=R24
	.DEF R0X19=R25
	.DEF R0X1A=R26
	.DEF R0X1B=R27
	.DEF R0X1C=R28
	.DEF R0X1D=R29
	.DEF R0X1E=R30
	.DEF R0X1F=R31

	.EQU __SRAM_START=0x0100
	.EQU __SRAM_END=0x10FF
	.EQU __DSTACK_SIZE=0x0400
	.EQU __HEAP_SIZE=0x0000
	.EQU __CLEAR_SRAM_SIZE=__SRAM_END-__SRAM_START+1

	.MACRO __CPD1N
	CPI  R30,LOW(@0)
	LDI  R26,HIGH(@0)
	CPC  R31,R26
	LDI  R26,BYTE3(@0)
	CPC  R22,R26
	LDI  R26,BYTE4(@0)
	CPC  R23,R26
	.ENDM

	.MACRO __CPD2N
	CPI  R26,LOW(@0)
	LDI  R30,HIGH(@0)
	CPC  R27,R30
	LDI  R30,BYTE3(@0)
	CPC  R24,R30
	LDI  R30,BYTE4(@0)
	CPC  R25,R30
	.ENDM

	.MACRO __CPWRR
	CP   R@0,R@2
	CPC  R@1,R@3
	.ENDM

	.MACRO __CPWRN
	CPI  R@0,LOW(@2)
	LDI  R30,HIGH(@2)
	CPC  R@1,R30
	.ENDM

	.MACRO __ADDB1MN
	SUBI R30,LOW(-@0-(@1))
	.ENDM

	.MACRO __ADDB2MN
	SUBI R26,LOW(-@0-(@1))
	.ENDM

	.MACRO __ADDW1MN
	SUBI R30,LOW(-@0-(@1))
	SBCI R31,HIGH(-@0-(@1))
	.ENDM

	.MACRO __ADDW2MN
	SUBI R26,LOW(-@0-(@1))
	SBCI R27,HIGH(-@0-(@1))
	.ENDM

	.MACRO __ADDW1FN
	SUBI R30,LOW(-2*@0-(@1))
	SBCI R31,HIGH(-2*@0-(@1))
	.ENDM

	.MACRO __ADDD1FN
	SUBI R30,LOW(-2*@0-(@1))
	SBCI R31,HIGH(-2*@0-(@1))
	SBCI R22,BYTE3(-2*@0-(@1))
	.ENDM

	.MACRO __ADDD1N
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	SBCI R22,BYTE3(-@0)
	SBCI R23,BYTE4(-@0)
	.ENDM

	.MACRO __ADDD2N
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	SBCI R24,BYTE3(-@0)
	SBCI R25,BYTE4(-@0)
	.ENDM

	.MACRO __SUBD1N
	SUBI R30,LOW(@0)
	SBCI R31,HIGH(@0)
	SBCI R22,BYTE3(@0)
	SBCI R23,BYTE4(@0)
	.ENDM

	.MACRO __SUBD2N
	SUBI R26,LOW(@0)
	SBCI R27,HIGH(@0)
	SBCI R24,BYTE3(@0)
	SBCI R25,BYTE4(@0)
	.ENDM

	.MACRO __ANDBMNN
	LDS  R30,@0+(@1)
	ANDI R30,LOW(@2)
	STS  @0+(@1),R30
	.ENDM

	.MACRO __ANDWMNN
	LDS  R30,@0+(@1)
	ANDI R30,LOW(@2)
	STS  @0+(@1),R30
	LDS  R30,@0+(@1)+1
	ANDI R30,HIGH(@2)
	STS  @0+(@1)+1,R30
	.ENDM

	.MACRO __ANDD1N
	ANDI R30,LOW(@0)
	ANDI R31,HIGH(@0)
	ANDI R22,BYTE3(@0)
	ANDI R23,BYTE4(@0)
	.ENDM

	.MACRO __ANDD2N
	ANDI R26,LOW(@0)
	ANDI R27,HIGH(@0)
	ANDI R24,BYTE3(@0)
	ANDI R25,BYTE4(@0)
	.ENDM

	.MACRO __ORBMNN
	LDS  R30,@0+(@1)
	ORI  R30,LOW(@2)
	STS  @0+(@1),R30
	.ENDM

	.MACRO __ORWMNN
	LDS  R30,@0+(@1)
	ORI  R30,LOW(@2)
	STS  @0+(@1),R30
	LDS  R30,@0+(@1)+1
	ORI  R30,HIGH(@2)
	STS  @0+(@1)+1,R30
	.ENDM

	.MACRO __ORD1N
	ORI  R30,LOW(@0)
	ORI  R31,HIGH(@0)
	ORI  R22,BYTE3(@0)
	ORI  R23,BYTE4(@0)
	.ENDM

	.MACRO __ORD2N
	ORI  R26,LOW(@0)
	ORI  R27,HIGH(@0)
	ORI  R24,BYTE3(@0)
	ORI  R25,BYTE4(@0)
	.ENDM

	.MACRO __DELAY_USB
	LDI  R24,LOW(@0)
__DELAY_USB_LOOP:
	DEC  R24
	BRNE __DELAY_USB_LOOP
	.ENDM

	.MACRO __DELAY_USW
	LDI  R24,LOW(@0)
	LDI  R25,HIGH(@0)
__DELAY_USW_LOOP:
	SBIW R24,1
	BRNE __DELAY_USW_LOOP
	.ENDM

	.MACRO __GETD1S
	LDD  R30,Y+@0
	LDD  R31,Y+@0+1
	LDD  R22,Y+@0+2
	LDD  R23,Y+@0+3
	.ENDM

	.MACRO __GETD2S
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	LDD  R24,Y+@0+2
	LDD  R25,Y+@0+3
	.ENDM

	.MACRO __PUTD1S
	STD  Y+@0,R30
	STD  Y+@0+1,R31
	STD  Y+@0+2,R22
	STD  Y+@0+3,R23
	.ENDM

	.MACRO __PUTD2S
	STD  Y+@0,R26
	STD  Y+@0+1,R27
	STD  Y+@0+2,R24
	STD  Y+@0+3,R25
	.ENDM

	.MACRO __PUTDZ2
	STD  Z+@0,R26
	STD  Z+@0+1,R27
	STD  Z+@0+2,R24
	STD  Z+@0+3,R25
	.ENDM

	.MACRO __CLRD1S
	STD  Y+@0,R30
	STD  Y+@0+1,R30
	STD  Y+@0+2,R30
	STD  Y+@0+3,R30
	.ENDM

	.MACRO __POINTB1MN
	LDI  R30,LOW(@0+(@1))
	.ENDM

	.MACRO __POINTW1MN
	LDI  R30,LOW(@0+(@1))
	LDI  R31,HIGH(@0+(@1))
	.ENDM

	.MACRO __POINTD1M
	LDI  R30,LOW(@0)
	LDI  R31,HIGH(@0)
	LDI  R22,BYTE3(@0)
	LDI  R23,BYTE4(@0)
	.ENDM

	.MACRO __POINTW1FN
	LDI  R30,LOW(2*@0+(@1))
	LDI  R31,HIGH(2*@0+(@1))
	.ENDM

	.MACRO __POINTD1FN
	LDI  R30,LOW(2*@0+(@1))
	LDI  R31,HIGH(2*@0+(@1))
	LDI  R22,BYTE3(2*@0+(@1))
	LDI  R23,BYTE4(2*@0+(@1))
	.ENDM

	.MACRO __POINTB2MN
	LDI  R26,LOW(@0+(@1))
	.ENDM

	.MACRO __POINTW2MN
	LDI  R26,LOW(@0+(@1))
	LDI  R27,HIGH(@0+(@1))
	.ENDM

	.MACRO __POINTW2FN
	LDI  R26,LOW(2*@0+(@1))
	LDI  R27,HIGH(2*@0+(@1))
	.ENDM

	.MACRO __POINTD2FN
	LDI  R26,LOW(2*@0+(@1))
	LDI  R27,HIGH(2*@0+(@1))
	LDI  R24,BYTE3(2*@0+(@1))
	LDI  R25,BYTE4(2*@0+(@1))
	.ENDM

	.MACRO __POINTBRM
	LDI  R@0,LOW(@1)
	.ENDM

	.MACRO __POINTWRM
	LDI  R@0,LOW(@2)
	LDI  R@1,HIGH(@2)
	.ENDM

	.MACRO __POINTBRMN
	LDI  R@0,LOW(@1+(@2))
	.ENDM

	.MACRO __POINTWRMN
	LDI  R@0,LOW(@2+(@3))
	LDI  R@1,HIGH(@2+(@3))
	.ENDM

	.MACRO __POINTWRFN
	LDI  R@0,LOW(@2*2+(@3))
	LDI  R@1,HIGH(@2*2+(@3))
	.ENDM

	.MACRO __GETD1N
	LDI  R30,LOW(@0)
	LDI  R31,HIGH(@0)
	LDI  R22,BYTE3(@0)
	LDI  R23,BYTE4(@0)
	.ENDM

	.MACRO __GETD2N
	LDI  R26,LOW(@0)
	LDI  R27,HIGH(@0)
	LDI  R24,BYTE3(@0)
	LDI  R25,BYTE4(@0)
	.ENDM

	.MACRO __GETB1MN
	LDS  R30,@0+(@1)
	.ENDM

	.MACRO __GETB1HMN
	LDS  R31,@0+(@1)
	.ENDM

	.MACRO __GETW1MN
	LDS  R30,@0+(@1)
	LDS  R31,@0+(@1)+1
	.ENDM

	.MACRO __GETD1MN
	LDS  R30,@0+(@1)
	LDS  R31,@0+(@1)+1
	LDS  R22,@0+(@1)+2
	LDS  R23,@0+(@1)+3
	.ENDM

	.MACRO __GETBRMN
	LDS  R@0,@1+(@2)
	.ENDM

	.MACRO __GETWRMN
	LDS  R@0,@2+(@3)
	LDS  R@1,@2+(@3)+1
	.ENDM

	.MACRO __GETWRZ
	LDD  R@0,Z+@2
	LDD  R@1,Z+@2+1
	.ENDM

	.MACRO __GETD2Z
	LDD  R26,Z+@0
	LDD  R27,Z+@0+1
	LDD  R24,Z+@0+2
	LDD  R25,Z+@0+3
	.ENDM

	.MACRO __GETB2MN
	LDS  R26,@0+(@1)
	.ENDM

	.MACRO __GETW2MN
	LDS  R26,@0+(@1)
	LDS  R27,@0+(@1)+1
	.ENDM

	.MACRO __GETD2MN
	LDS  R26,@0+(@1)
	LDS  R27,@0+(@1)+1
	LDS  R24,@0+(@1)+2
	LDS  R25,@0+(@1)+3
	.ENDM

	.MACRO __PUTB1MN
	STS  @0+(@1),R30
	.ENDM

	.MACRO __PUTW1MN
	STS  @0+(@1),R30
	STS  @0+(@1)+1,R31
	.ENDM

	.MACRO __PUTD1MN
	STS  @0+(@1),R30
	STS  @0+(@1)+1,R31
	STS  @0+(@1)+2,R22
	STS  @0+(@1)+3,R23
	.ENDM

	.MACRO __PUTB1EN
	LDI  R26,LOW(@0+(@1))
	LDI  R27,HIGH(@0+(@1))
	CALL __EEPROMWRB
	.ENDM

	.MACRO __PUTW1EN
	LDI  R26,LOW(@0+(@1))
	LDI  R27,HIGH(@0+(@1))
	CALL __EEPROMWRW
	.ENDM

	.MACRO __PUTD1EN
	LDI  R26,LOW(@0+(@1))
	LDI  R27,HIGH(@0+(@1))
	CALL __EEPROMWRD
	.ENDM

	.MACRO __PUTBR0MN
	STS  @0+(@1),R0
	.ENDM

	.MACRO __PUTBMRN
	STS  @0+(@1),R@2
	.ENDM

	.MACRO __PUTWMRN
	STS  @0+(@1),R@2
	STS  @0+(@1)+1,R@3
	.ENDM

	.MACRO __PUTBZR
	STD  Z+@1,R@0
	.ENDM

	.MACRO __PUTWZR
	STD  Z+@2,R@0
	STD  Z+@2+1,R@1
	.ENDM

	.MACRO __GETW1R
	MOV  R30,R@0
	MOV  R31,R@1
	.ENDM

	.MACRO __GETW2R
	MOV  R26,R@0
	MOV  R27,R@1
	.ENDM

	.MACRO __GETWRN
	LDI  R@0,LOW(@2)
	LDI  R@1,HIGH(@2)
	.ENDM

	.MACRO __PUTW1R
	MOV  R@0,R30
	MOV  R@1,R31
	.ENDM

	.MACRO __PUTW2R
	MOV  R@0,R26
	MOV  R@1,R27
	.ENDM

	.MACRO __ADDWRN
	SUBI R@0,LOW(-@2)
	SBCI R@1,HIGH(-@2)
	.ENDM

	.MACRO __ADDWRR
	ADD  R@0,R@2
	ADC  R@1,R@3
	.ENDM

	.MACRO __SUBWRN
	SUBI R@0,LOW(@2)
	SBCI R@1,HIGH(@2)
	.ENDM

	.MACRO __SUBWRR
	SUB  R@0,R@2
	SBC  R@1,R@3
	.ENDM

	.MACRO __ANDWRN
	ANDI R@0,LOW(@2)
	ANDI R@1,HIGH(@2)
	.ENDM

	.MACRO __ANDWRR
	AND  R@0,R@2
	AND  R@1,R@3
	.ENDM

	.MACRO __ORWRN
	ORI  R@0,LOW(@2)
	ORI  R@1,HIGH(@2)
	.ENDM

	.MACRO __ORWRR
	OR   R@0,R@2
	OR   R@1,R@3
	.ENDM

	.MACRO __EORWRR
	EOR  R@0,R@2
	EOR  R@1,R@3
	.ENDM

	.MACRO __GETWRS
	LDD  R@0,Y+@2
	LDD  R@1,Y+@2+1
	.ENDM

	.MACRO __PUTBSR
	STD  Y+@1,R@0
	.ENDM

	.MACRO __PUTWSR
	STD  Y+@2,R@0
	STD  Y+@2+1,R@1
	.ENDM

	.MACRO __MOVEWRR
	MOV  R@0,R@2
	MOV  R@1,R@3
	.ENDM

	.MACRO __INWR
	IN   R@0,@2
	IN   R@1,@2+1
	.ENDM

	.MACRO __OUTWR
	OUT  @2+1,R@1
	OUT  @2,R@0
	.ENDM

	.MACRO __CALL1MN
	LDS  R30,@0+(@1)
	LDS  R31,@0+(@1)+1
	ICALL
	.ENDM

	.MACRO __CALL1FN
	LDI  R30,LOW(2*@0+(@1))
	LDI  R31,HIGH(2*@0+(@1))
	CALL __GETW1PF
	ICALL
	.ENDM

	.MACRO __CALL2EN
	PUSH R26
	PUSH R27
	LDI  R26,LOW(@0+(@1))
	LDI  R27,HIGH(@0+(@1))
	CALL __EEPROMRDW
	POP  R27
	POP  R26
	ICALL
	.ENDM

	.MACRO __CALL2EX
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	CALL __EEPROMRDD
	ICALL
	.ENDM

	.MACRO __GETW1STACK
	IN   R30,SPL
	IN   R31,SPH
	ADIW R30,@0+1
	LD   R0,Z+
	LD   R31,Z
	MOV  R30,R0
	.ENDM

	.MACRO __GETD1STACK
	IN   R30,SPL
	IN   R31,SPH
	ADIW R30,@0+1
	LD   R0,Z+
	LD   R1,Z+
	LD   R22,Z
	MOVW R30,R0
	.ENDM

	.MACRO __NBST
	BST  R@0,@1
	IN   R30,SREG
	LDI  R31,0x40
	EOR  R30,R31
	OUT  SREG,R30
	.ENDM


	.MACRO __PUTB1SN
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1SN
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1SN
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1SNS
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	ADIW R26,@1
	ST   X,R30
	.ENDM

	.MACRO __PUTW1SNS
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	ADIW R26,@1
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1SNS
	LDD  R26,Y+@0
	LDD  R27,Y+@0+1
	ADIW R26,@1
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1PMN
	LDS  R26,@0
	LDS  R27,@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1PMN
	LDS  R26,@0
	LDS  R27,@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1PMN
	LDS  R26,@0
	LDS  R27,@0+1
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1PMNS
	LDS  R26,@0
	LDS  R27,@0+1
	ADIW R26,@1
	ST   X,R30
	.ENDM

	.MACRO __PUTW1PMNS
	LDS  R26,@0
	LDS  R27,@0+1
	ADIW R26,@1
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1PMNS
	LDS  R26,@0
	LDS  R27,@0+1
	ADIW R26,@1
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1RN
	MOVW R26,R@0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1RN
	MOVW R26,R@0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1RN
	MOVW R26,R@0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1RNS
	MOVW R26,R@0
	ADIW R26,@1
	ST   X,R30
	.ENDM

	.MACRO __PUTW1RNS
	MOVW R26,R@0
	ADIW R26,@1
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1RNS
	MOVW R26,R@0
	ADIW R26,@1
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1RON
	MOV  R26,R@0
	MOV  R27,R@1
	SUBI R26,LOW(-@2)
	SBCI R27,HIGH(-@2)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1RON
	MOV  R26,R@0
	MOV  R27,R@1
	SUBI R26,LOW(-@2)
	SBCI R27,HIGH(-@2)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1RON
	MOV  R26,R@0
	MOV  R27,R@1
	SUBI R26,LOW(-@2)
	SBCI R27,HIGH(-@2)
	CALL __PUTDP1
	.ENDM

	.MACRO __PUTB1RONS
	MOV  R26,R@0
	MOV  R27,R@1
	ADIW R26,@2
	ST   X,R30
	.ENDM

	.MACRO __PUTW1RONS
	MOV  R26,R@0
	MOV  R27,R@1
	ADIW R26,@2
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1RONS
	MOV  R26,R@0
	MOV  R27,R@1
	ADIW R26,@2
	CALL __PUTDP1
	.ENDM


	.MACRO __GETB1SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	LD   R30,Z
	.ENDM

	.MACRO __GETB1HSX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	LD   R31,Z
	.ENDM

	.MACRO __GETW1SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	LD   R0,Z+
	LD   R31,Z
	MOV  R30,R0
	.ENDM

	.MACRO __GETD1SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	LD   R0,Z+
	LD   R1,Z+
	LD   R22,Z+
	LD   R23,Z
	MOVW R30,R0
	.ENDM

	.MACRO __GETB2SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R26,X
	.ENDM

	.MACRO __GETW2SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R0,X+
	LD   R27,X
	MOV  R26,R0
	.ENDM

	.MACRO __GETD2SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R0,X+
	LD   R1,X+
	LD   R24,X+
	LD   R25,X
	MOVW R26,R0
	.ENDM

	.MACRO __GETBRSX
	MOVW R30,R28
	SUBI R30,LOW(-@1)
	SBCI R31,HIGH(-@1)
	LD   R@0,Z
	.ENDM

	.MACRO __GETWRSX
	MOVW R30,R28
	SUBI R30,LOW(-@2)
	SBCI R31,HIGH(-@2)
	LD   R@0,Z+
	LD   R@1,Z
	.ENDM

	.MACRO __GETBRSX2
	MOVW R26,R28
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	LD   R@0,X
	.ENDM

	.MACRO __GETWRSX2
	MOVW R26,R28
	SUBI R26,LOW(-@2)
	SBCI R27,HIGH(-@2)
	LD   R@0,X+
	LD   R@1,X
	.ENDM

	.MACRO __LSLW8SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	LD   R31,Z
	CLR  R30
	.ENDM

	.MACRO __PUTB1SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	ST   X+,R30
	ST   X+,R31
	ST   X+,R22
	ST   X,R23
	.ENDM

	.MACRO __CLRW1SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	ST   X+,R30
	ST   X,R30
	.ENDM

	.MACRO __CLRD1SX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	ST   X+,R30
	ST   X+,R30
	ST   X+,R30
	ST   X,R30
	.ENDM

	.MACRO __PUTB2SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	ST   Z,R26
	.ENDM

	.MACRO __PUTW2SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	ST   Z+,R26
	ST   Z,R27
	.ENDM

	.MACRO __PUTD2SX
	MOVW R30,R28
	SUBI R30,LOW(-@0)
	SBCI R31,HIGH(-@0)
	ST   Z+,R26
	ST   Z+,R27
	ST   Z+,R24
	ST   Z,R25
	.ENDM

	.MACRO __PUTBSRX
	MOVW R30,R28
	SUBI R30,LOW(-@1)
	SBCI R31,HIGH(-@1)
	ST   Z,R@0
	.ENDM

	.MACRO __PUTWSRX
	MOVW R30,R28
	SUBI R30,LOW(-@2)
	SBCI R31,HIGH(-@2)
	ST   Z+,R@0
	ST   Z,R@1
	.ENDM

	.MACRO __PUTB1SNX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R0,X+
	LD   R27,X
	MOV  R26,R0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X,R30
	.ENDM

	.MACRO __PUTW1SNX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R0,X+
	LD   R27,X
	MOV  R26,R0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X+,R30
	ST   X,R31
	.ENDM

	.MACRO __PUTD1SNX
	MOVW R26,R28
	SUBI R26,LOW(-@0)
	SBCI R27,HIGH(-@0)
	LD   R0,X+
	LD   R27,X
	MOV  R26,R0
	SUBI R26,LOW(-@1)
	SBCI R27,HIGH(-@1)
	ST   X+,R30
	ST   X+,R31
	ST   X+,R22
	ST   X,R23
	.ENDM

	.MACRO __MULBRR
	MULS R@0,R@1
	MOVW R30,R0
	.ENDM

	.MACRO __MULBRRU
	MUL  R@0,R@1
	MOVW R30,R0
	.ENDM

	.MACRO __MULBRR0
	MULS R@0,R@1
	.ENDM

	.MACRO __MULBRRU0
	MUL  R@0,R@1
	.ENDM

	.MACRO __MULBNWRU
	LDI  R26,@2
	MUL  R26,R@0
	MOVW R30,R0
	MUL  R26,R@1
	ADD  R31,R0
	.ENDM

;NAME DEFINITIONS FOR GLOBAL VARIABLES ALLOCATED TO REGISTERS
	.DEF _btn_event=R5
	.DEF _key_event=R4
	.DEF _lcd_dirty=R7
	.DEF _glcd_dirty=R6
	.DEF _game_state=R9
	.DEF _auto_mode=R8
	.DEF _map_id=R11
	.DEF _last_result=R10
	.DEF _angle=R12
	.DEF _angle_msb=R13

	.CSEG
	.ORG 0x00

;START OF CODE MARKER
__START_OF_CODE:

;INTERRUPT VECTORS
	JMP  __RESET
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  _timer0_ovf_isr
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00
	JMP  0x00

_V0_TABLE:
	.DB  0x0,0x0,0x0,0x0,0x9A,0x99,0x19,0x40
	.DB  0xCD,0xCC,0x4C,0x40,0x33,0x33,0x83,0x40
_MAPS:
	.DB  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	.DB  0x0,0x46,0x0,0xB,0x0,0x6,0x0,0xA
	.DB  0x0,0xA,0x0,0x0,0x1,0x29,0x0,0x0
	.DB  0x0,0x3,0x0,0x18,0x0,0x46,0x0,0xB
	.DB  0x0,0x6,0x0,0xA,0x0,0xA,0x0,0x0
	.DB  0x0,0x0,0x0,0x0,0x0,0x0,0x0,0x0
	.DB  0x0,0x46,0x0,0xB,0x0,0x4,0x0,0x6
	.DB  0x0,0x24,0x0,0x1
_seg7:
	.DB  0xFC,0x60,0xDA,0xF2,0x66,0xB6,0xBE,0xE0
	.DB  0xFE,0xF6
_tbl10_G102:
	.DB  0x10,0x27,0xE8,0x3,0x64,0x0,0xA,0x0
	.DB  0x1,0x0
_tbl16_G102:
	.DB  0x0,0x10,0x0,0x1,0x10,0x0,0x1,0x0

;GLOBAL REGISTER VARIABLES INITIALIZATION
__REG_VARS:
	.DB  0x0,0x0,0x1,0x1
	.DB  0x0,0x0,0x0,0x1
	.DB  0x2D,0x0

_0x3:
	.DB  0x1
_0x4:
	.DB  0x2
_0x5:
	.DB  0xA
_0x6:
	.DB  0x1
_0x0:
	.DB  0x4D,0x3A,0x25,0x63,0x20,0x41,0x3A,0x25
	.DB  0x2D,0x32,0x64,0x20,0x4D,0x61,0x70,0x3A
	.DB  0x25,0x64,0x20,0x20,0x0,0x4C,0x75,0x63
	.DB  0x3A,0x25,0x64,0x20,0x54,0x52,0x55,0x4E
	.DB  0x47,0x20,0x20,0x20,0x20,0x20,0x0,0x4C
	.DB  0x75,0x63,0x3A,0x25,0x64,0x20,0x54,0x52
	.DB  0x55,0x4F,0x54,0x20,0x20,0x20,0x20,0x20
	.DB  0x0,0x4C,0x75,0x63,0x3A,0x25,0x64,0x20
	.DB  0x43,0x48,0x4F,0x20,0x20,0x20,0x20,0x20
	.DB  0x20,0x20,0x0
_0x2000003:
	.DB  0x80,0xC0
_0x2060060:
	.DB  0x1
_0x2060000:
	.DB  0x2D,0x4E,0x41,0x4E,0x0,0x49,0x4E,0x46
	.DB  0x0

__GLOBAL_INI_TBL:
	.DW  0x0A
	.DW  0x04
	.DW  __REG_VARS*2

	.DW  0x01
	.DW  _auto_angle_dir
	.DW  _0x3*2

	.DW  0x01
	.DW  _power_lvl
	.DW  _0x4*2

	.DW  0x01
	.DW  _target_y
	.DW  _0x5*2

	.DW  0x01
	.DW  _target_dir
	.DW  _0x6*2

	.DW  0x02
	.DW  __base_y_G100
	.DW  _0x2000003*2

	.DW  0x01
	.DW  __seed_G103
	.DW  _0x2060060*2

_0xFFFFFFFF:
	.DW  0

#define __GLOBAL_INI_TBL_PRESENT 1

__RESET:
	CLI
	CLR  R30
	OUT  EECR,R30

;INTERRUPT VECTORS ARE PLACED
;AT THE START OF FLASH
	LDI  R31,1
	OUT  MCUCR,R31
	OUT  MCUCR,R30
	STS  XMCRB,R30

;CLEAR R2-R14
	LDI  R24,(14-2)+1
	LDI  R26,2
	CLR  R27
__CLEAR_REG:
	ST   X+,R30
	DEC  R24
	BRNE __CLEAR_REG

;CLEAR SRAM
	LDI  R24,LOW(__CLEAR_SRAM_SIZE)
	LDI  R25,HIGH(__CLEAR_SRAM_SIZE)
	LDI  R26,LOW(__SRAM_START)
	LDI  R27,HIGH(__SRAM_START)
__CLEAR_SRAM:
	ST   X+,R30
	SBIW R24,1
	BRNE __CLEAR_SRAM

;GLOBAL VARIABLES INITIALIZATION
	LDI  R30,LOW(__GLOBAL_INI_TBL*2)
	LDI  R31,HIGH(__GLOBAL_INI_TBL*2)
__GLOBAL_INI_NEXT:
	LPM  R24,Z+
	LPM  R25,Z+
	SBIW R24,0
	BREQ __GLOBAL_INI_END
	LPM  R26,Z+
	LPM  R27,Z+
	LPM  R0,Z+
	LPM  R1,Z+
	MOVW R22,R30
	MOVW R30,R0
__GLOBAL_INI_LOOP:
	LPM  R0,Z+
	ST   X+,R0
	SBIW R24,1
	BRNE __GLOBAL_INI_LOOP
	MOVW R30,R22
	RJMP __GLOBAL_INI_NEXT
__GLOBAL_INI_END:

	OUT  RAMPZ,R24

;HARDWARE STACK POINTER INITIALIZATION
	LDI  R30,LOW(__SRAM_END-__HEAP_SIZE)
	OUT  SPL,R30
	LDI  R30,HIGH(__SRAM_END-__HEAP_SIZE)
	OUT  SPH,R30

;DATA STACK POINTER INITIALIZATION
	LDI  R28,LOW(__SRAM_START+__DSTACK_SIZE)
	LDI  R29,HIGH(__SRAM_START+__DSTACK_SIZE)

	JMP  _main

	.ESEG
	.ORG 0

	.DSEG
	.ORG 0x500

	.CSEG
;#include <mega128.h>
	#ifndef __SLEEP_DEFINED__
	#define __SLEEP_DEFINED__
	.EQU __se_bit=0x20
	.EQU __sm_mask=0x1C
	.EQU __sm_powerdown=0x10
	.EQU __sm_powersave=0x18
	.EQU __sm_standby=0x14
	.EQU __sm_ext_standby=0x1C
	.EQU __sm_adc_noise_red=0x08
	.SET power_ctrl_reg=mcucr
	#endif
;#include <alcd.h>
;#include <delay.h>
;#include <math.h>
;#include <stdio.h>
;
;// 2. DINH NGHIA CHAN PHAN CUNG
;#define BT1     PINB.2   // Nut ban
;#define BT2     PINB.3   // Tang goc nang nong phao (+Goc)
;#define BT3     PINB.0   // Giam goc nang nong phao (-Goc)
;
;#define NOKIA_DC_BIT   0 // PG0
;#define NOKIA_DIN_BIT  1 // PG1
;#define NOKIA_CLK_BIT  2 // PG2
;#define NOKIA_RST_BIT  3 // PG3
;#define NOKIA_CE_BIT   4 // PG4
;
;#define RELAY1  PORTC.3  // Ro-le 1
;#define LED_R   PORTD.4  // LED Do (Ban truot)
;#define LED_G   PORTD.5  // LED Xanh la (Ban trung)
;#define LED_B   PORTD.6  // LED Xanh duong (San sang ban)
;#define LCD_BL  PORTD.7  // Den nen LCD 16x2 & Nokia 5110
;
;#define ST_AIM    0
;#define ST_FLY    1
;#define ST_RESULT 2
;
;#define SCREEN_W      84
;#define SCREEN_H      48
;#define CANNON_X      6
;#define CANNON_Y      5
;#define BARREL_LEN    12
;#define GRAVITY       0.145f
;#define BOUNCE_FACTOR 0.75f
;
;// 3. BIEN TOAN CUC & MANG DU LIEU DUNG CHUNG
;unsigned char btn_event  = 0;
;unsigned char key_event  = 0;
;unsigned char lcd_dirty  = 1;
;unsigned char glcd_dirty = 1;
;
;unsigned char game_state   = ST_AIM;
;unsigned char auto_mode    = 0;
;unsigned char map_id       = 1;
;unsigned char last_result  = 0; // 0: COLLISION_NONE (chua co kq), 1: COLLISION_HIT (trung muc tieu), 2: COLLISION_MISS  ...
;volatile unsigned char state_timer = 0; // tg hien thi kq ban
;volatile unsigned char relay_timer = 0; // dem lui tao do rong xung role
;
;int angle                  = 45;
;signed char auto_angle_dir = 1; // Chiều pháo (auto), -1: giảm, 1: tăng

	.DSEG
;unsigned char power_lvl    = 2;
;unsigned char score        = 0;
;unsigned char shots        = 0;
;
;float ball_x, ball_y;
;float vx, vy;
;int target_y           = 10;
;signed char target_dir = 1;
;
;flash float V0_TABLE[4] = {0.0f, 2.4f, 3.2f, 4.1f}; // pxls / tick
;
;char lcd_buf[17];
;char lcd_buf2[17];
;
;typedef struct {
;    unsigned char has_wall;
;    int wall_x, wall_y;
;    int wall_w, wall_h;
;    int basket_x;
;    int basket_w, basket_h;
;    int basket_min_y;
;    int basket_max_y;
;    unsigned char is_moving;
;} MapConfig;
;
;flash MapConfig MAPS[3] = {
;    {0,  0, 0, 0,  0, 70, 11, 6, 10, 10, 0}, // Map 1: Khung chu nhat huong len co dinh
;    {1, 41, 0, 3, 24, 70, 11, 6, 10, 10, 0}, // Map 2: Tuong chan (rong 3px) + khung chu nhat
;    {0,  0, 0, 0,  0, 70, 11, 4,  6, 36, 1}  // Map 3: Vong tron rong ruot di chuyen
;};
;
;MapConfig current_map;
;volatile unsigned char digit[4];
;
;
;// 4. KHAI BAO NGUYEN MAU HAM
;void input_init(void);
;void map_load(unsigned char id);
;void physics_set_angle(int delta);
;void physics_launch_ball(void);
;void glcd_ui_init(void);
;void glcd_render_frame(void);
;void feedback_init(void);
;void lcd_update_status(void);
;void led7_set(unsigned char sc, unsigned char sh);
;void timer0_ovf_init(void);
;void rgb_set_state(unsigned char state);
;
;
;// NHOM 1: KHOI TAO & DIEU PHOI HE THONG
;#define RELAY_PULSE_TICKS 5 // tg role muc cao
;#define AUTO_SCAN_TICKS   5 // CK cap nhat nong (auto)
;#define AUTO_ANGLE_STEP   3 // buoc nhay goc moi lan quet (auto)
;#define AUTO_FIRE_TICKS   35 // tg cho ban (auto)
;
;static unsigned char auto_scan_cnt = 0; // dem so nhip doi nong phao (auto) (0-5)
;static unsigned char auto_fire_cnt = 0; // dem so nhip ban (auto) (0-35)
;
;void auto_reset_counters(void) {
; 0000 006D void auto_reset_counters(void) {

	.CSEG
_auto_reset_counters:
; .FSTART _auto_reset_counters
; 0000 006E     auto_scan_cnt = 0;
	LDI  R30,LOW(0)
	STS  _auto_scan_cnt_G000,R30
; 0000 006F     auto_fire_cnt = 0;
	STS  _auto_fire_cnt_G000,R30
; 0000 0070 }
	RET
; .FEND
;
;void system_init(void) {
; 0000 0072 void system_init(void) {
_system_init:
; .FSTART _system_init
; 0000 0073     // #asm
; 0000 0074     //     in   r30, 0x34
; 0000 0075     //     ori  r30, 0x80
; 0000 0076     //     out  0x34, r30
; 0000 0077     //     out  0x34, r30
; 0000 0078     // #endasm
; 0000 0079 
; 0000 007A     DDRD.7 = 1;
	SBI  0x11,7
; 0000 007B     LCD_BL = 1;
	SBI  0x12,7
; 0000 007C 
; 0000 007D     input_init();
	RCALL _input_init
; 0000 007E     feedback_init();
	CALL _feedback_init
; 0000 007F     led7_set(0, 0);
	LDI  R30,LOW(0)
	ST   -Y,R30
	LDI  R26,LOW(0)
	CALL _led7_set
; 0000 0080     glcd_ui_init();
	CALL _glcd_ui_init
; 0000 0081 
; 0000 0082     timer0_ovf_init();
	CALL _timer0_ovf_init
; 0000 0083 }
	RET
; .FEND
;
;void game_reset(void) {
; 0000 0085 void game_reset(void) {
_game_reset:
; .FSTART _game_reset
; 0000 0086     btn_event = 0;
	CLR  R5
; 0000 0087     key_event = 0;
	CLR  R4
; 0000 0088     state_timer = 0;
	LDI  R30,LOW(0)
	STS  _state_timer,R30
; 0000 0089     relay_timer = 0;
	STS  _relay_timer,R30
; 0000 008A     RELAY1 = 0;
	CBI  0x15,3
; 0000 008B     auto_reset_counters();
	RCALL _auto_reset_counters
; 0000 008C 
; 0000 008D     game_state = ST_AIM;
	CLR  R9
; 0000 008E     auto_mode = 0;
	CLR  R8
; 0000 008F     map_id = 1;
	LDI  R30,LOW(1)
	MOV  R11,R30
; 0000 0090     last_result = 0;
	CLR  R10
; 0000 0091     angle = 45;
	LDI  R30,LOW(45)
	LDI  R31,HIGH(45)
	MOVW R12,R30
; 0000 0092     auto_angle_dir = 1;
	LDI  R30,LOW(1)
	STS  _auto_angle_dir,R30
; 0000 0093     power_lvl = 2;
	LDI  R30,LOW(2)
	STS  _power_lvl,R30
; 0000 0094     score = 0;
	LDI  R30,LOW(0)
	STS  _score,R30
; 0000 0095     shots = 0;
	STS  _shots,R30
; 0000 0096 
; 0000 0097     ball_x = (float)CANNON_X;
	CALL SUBOPT_0x0
; 0000 0098     ball_y = (float)CANNON_Y;
; 0000 0099     vx = 0.0f;
; 0000 009A     vy = 0.0f;
; 0000 009B 
; 0000 009C     map_load(1);
	LDI  R26,LOW(1)
	RCALL _map_load
; 0000 009D     led7_set(score, shots);
	CALL SUBOPT_0x1
; 0000 009E     rgb_set_state(0);
	CALL SUBOPT_0x2
; 0000 009F 
; 0000 00A0     lcd_dirty = 1;
; 0000 00A1     glcd_dirty = 1;
; 0000 00A2     lcd_update_status();
	CALL _lcd_update_status
; 0000 00A3     glcd_render_frame();
	CALL _glcd_render_frame
; 0000 00A4 }
	RET
; .FEND
;
;void trigger_fire(void) {
; 0000 00A6 void trigger_fire(void) {
_trigger_fire:
; .FSTART _trigger_fire
; 0000 00A7     if (game_state != ST_AIM) return;
	TST  R9
	BREQ _0xD
	RET
; 0000 00A8 
; 0000 00A9     if (shots < 99) {
_0xD:
	LDS  R26,_shots
	CPI  R26,LOW(0x63)
	BRSH _0xE
; 0000 00AA         shots++;
	LDS  R30,_shots
	SUBI R30,-LOW(1)
	STS  _shots,R30
; 0000 00AB     }
; 0000 00AC     led7_set(score, shots);
_0xE:
	CALL SUBOPT_0x1
; 0000 00AD 
; 0000 00AE     RELAY1 = 1;
	SBI  0x15,3
; 0000 00AF     relay_timer = RELAY_PULSE_TICKS;
	LDI  R30,LOW(5)
	STS  _relay_timer,R30
; 0000 00B0 
; 0000 00B1     physics_launch_ball();
	RCALL _physics_launch_ball
; 0000 00B2 
; 0000 00B3     last_result = 0;
	CLR  R10
; 0000 00B4     game_state = ST_FLY;
	LDI  R30,LOW(1)
	MOV  R9,R30
; 0000 00B5     auto_reset_counters();
	RCALL _auto_reset_counters
; 0000 00B6     lcd_dirty = 1;
	LDI  R30,LOW(1)
	MOV  R7,R30
; 0000 00B7     glcd_dirty = 1;
	RJMP _0x20C000F
; 0000 00B8 }
; .FEND
;
;// Dieu khien nong auto
;void auto_step(void) {
; 0000 00BB void auto_step(void) {
_auto_step:
; .FSTART _auto_step
; 0000 00BC     if (game_state != ST_AIM) return;
	TST  R9
	BREQ _0x11
	RET
; 0000 00BD 
; 0000 00BE     if (++auto_scan_cnt >= AUTO_SCAN_TICKS) {
_0x11:
	LDS  R26,_auto_scan_cnt_G000
	SUBI R26,-LOW(1)
	STS  _auto_scan_cnt_G000,R26
	CPI  R26,LOW(0x5)
	BRLO _0x12
; 0000 00BF         auto_scan_cnt = 0;
	LDI  R30,LOW(0)
	STS  _auto_scan_cnt_G000,R30
; 0000 00C0 
; 0000 00C1         if (auto_angle_dir == 1) {
	LDS  R26,_auto_angle_dir
	CPI  R26,LOW(0x1)
	BRNE _0x13
; 0000 00C2             physics_set_angle(AUTO_ANGLE_STEP);
	LDI  R26,LOW(3)
	LDI  R27,0
	RCALL _physics_set_angle
; 0000 00C3             if (angle >= 75) {
	LDI  R30,LOW(75)
	LDI  R31,HIGH(75)
	CP   R12,R30
	CPC  R13,R31
	BRLT _0x14
; 0000 00C4                 auto_angle_dir = -1;
	LDI  R30,LOW(255)
	STS  _auto_angle_dir,R30
; 0000 00C5             }
; 0000 00C6         } else {
_0x14:
	RJMP _0x15
_0x13:
; 0000 00C7             physics_set_angle(-AUTO_ANGLE_STEP);
	LDI  R26,LOW(65533)
	LDI  R27,HIGH(65533)
	RCALL _physics_set_angle
; 0000 00C8             if (angle <= 15) {
	LDI  R30,LOW(15)
	LDI  R31,HIGH(15)
	CP   R30,R12
	CPC  R31,R13
	BRLT _0x16
; 0000 00C9                 auto_angle_dir = 1;
	LDI  R30,LOW(1)
	STS  _auto_angle_dir,R30
; 0000 00CA             }
; 0000 00CB         }
_0x16:
_0x15:
; 0000 00CC 
; 0000 00CD         lcd_dirty = 1;
	CALL SUBOPT_0x3
; 0000 00CE         glcd_dirty = 1;
; 0000 00CF     }
; 0000 00D0 
; 0000 00D1     if (++auto_fire_cnt >= AUTO_FIRE_TICKS) {
_0x12:
	LDS  R26,_auto_fire_cnt_G000
	SUBI R26,-LOW(1)
	STS  _auto_fire_cnt_G000,R26
	CPI  R26,LOW(0x23)
	BRLO _0x17
; 0000 00D2         auto_fire_cnt = 0;
	LDI  R30,LOW(0)
	STS  _auto_fire_cnt_G000,R30
; 0000 00D3         trigger_fire();
	RCALL _trigger_fire
; 0000 00D4     }
; 0000 00D5 }
_0x17:
	RET
; .FEND
;
;
;// NHOM 2: GIAO TIEP DAU VAO (NUT BAM PB0, PB2, PB3 & MA TRAN PHIM)
;#define INPUT_REPEAT_DELAY 20 // tg tre nhan giu nut
;#define INPUT_REPEAT_STEP   5 // so ck lap nhan giu
;
;typedef struct {
;    unsigned char previous; // luu trang thai truoc do 1 ck
;    unsigned char stable; // trang thai da xac nhan on dinh
;} InputFilter;
;
;static InputFilter button_filter, keypad_filter;
;static unsigned char repeat_ticks; // bo dem lui canh tg nhan giu nut bt2 bt3
;
;// Ham chong doi phim
;static unsigned char press_event(InputFilter *filter, unsigned char sample) {
; 0000 00E5 static unsigned char press_event(InputFilter *filter, unsigned char sample) {
_press_event_G000:
; .FSTART _press_event_G000
; 0000 00E6     if (sample == filter->previous && sample != filter->stable) {
	ST   -Y,R26
;	*filter -> Y+1
;	sample -> Y+0
	LDD  R26,Y+1
	LDD  R27,Y+1+1
	LD   R30,X
	LD   R26,Y
	CP   R30,R26
	BRNE _0x19
	LDD  R30,Y+1
	LDD  R31,Y+1+1
	LDD  R30,Z+1
	CP   R30,R26
	BRNE _0x1A
_0x19:
	RJMP _0x18
_0x1A:
; 0000 00E7         filter->stable = sample;
	LD   R30,Y
	__PUTB1SNS 1,1
; 0000 00E8         return sample;
	RJMP _0x20C0013
; 0000 00E9     }
; 0000 00EA     filter->previous = sample;
_0x18:
	LD   R30,Y
	LDD  R26,Y+1
	LDD  R27,Y+1+1
	ST   X,R30
; 0000 00EB     return 0;
	LDI  R30,LOW(0)
_0x20C0013:
	ADIW R28,3
	RET
; 0000 00EC }
; .FEND
;
;void input_init(void) {
; 0000 00EE void input_init(void) {
_input_init:
; .FSTART _input_init
; 0000 00EF     DDRB.2 = 0; DDRB.3 = 0; DDRB.0 = 0;
	CBI  0x17,2
	CBI  0x17,3
	CBI  0x17,0
; 0000 00F0     PORTB.2 = 1; PORTB.3 = 1; PORTB.0 = 1;
	SBI  0x18,2
	SBI  0x18,3
	SBI  0x18,0
; 0000 00F1 
; 0000 00F2     button_filter.previous = button_filter.stable = 0;
	LDI  R30,LOW(0)
	__PUTB1MN _button_filter_G000,1
	STS  _button_filter_G000,R30
; 0000 00F3     keypad_filter.previous = keypad_filter.stable = 0;
	__PUTB1MN _keypad_filter_G000,1
	STS  _keypad_filter_G000,R30
; 0000 00F4     btn_event = key_event = repeat_ticks = 0;
	STS  _repeat_ticks_G000,R30
	MOV  R4,R30
	MOV  R5,R30
; 0000 00F5 }
	RET
; .FEND
;
;// Quet ma tran 3x3 chuan board QG.20.07 (Cot 1: PF1, Cot 2: PF3, Cot 3: PF5)
;unsigned char keypad_scan(void) {
; 0000 00F8 unsigned char keypad_scan(void) {
_keypad_scan:
; .FSTART _keypad_scan
; 0000 00F9     unsigned char saved_sreg, saved_pa7, i;
; 0000 00FA     unsigned int mask = 0;
; 0000 00FB 
; 0000 00FC     saved_sreg = SREG; //luu trang thai ngat hien tai
	CALL __SAVELOCR6
;	saved_sreg -> R17
;	saved_pa7 -> R16
;	i -> R19
;	mask -> R20,R21
	__GETWRN 20,21,0
	IN   R17,63
; 0000 00FD     #asm("cli")
	cli
; 0000 00FE 
; 0000 00FF     saved_pa7 = PORTA.7;
	LDI  R30,0
	SBIC 0x1B,7
	LDI  R30,1
	MOV  R16,R30
; 0000 0100     PORTF   = 0x00;
	LDI  R30,LOW(0)
	STS  98,R30
; 0000 0101     DDRF    = 0x00;
	STS  97,R30
; 0000 0102     PORTA.7 = 1;
	SBI  0x1B,7
; 0000 0103 
; 0000 0104     // Buoc 1: Keo Cot 1 (PF1) xuong 0 -> K0, K3, K6
; 0000 0105     PORTF = (1 << 0) | (1 << 2) | (1 << 4);
	LDI  R30,LOW(21)
	STS  98,R30
; 0000 0106     DDRF  = (1 << 1);
	LDI  R30,LOW(2)
	CALL SUBOPT_0x4
; 0000 0107     delay_us(15);
; 0000 0108     if (!(PINF & (1 << 2))) mask |= (1U << 0);
	SBIS 0x0,2
	ORI  R20,LOW(1)
; 0000 0109     if (!(PINF & (1 << 4))) mask |= (1U << 3);
	SBIS 0x0,4
	ORI  R20,LOW(8)
; 0000 010A     if (!(PINF & (1 << 0))) mask |= (1U << 6);
	SBIS 0x0,0
	ORI  R20,LOW(64)
; 0000 010B     DDRF  = 0x00;
	CALL SUBOPT_0x5
; 0000 010C 
; 0000 010D     // Buoc 2: Keo Cot 2 (PF3) xuong 0 -> K1, K4, K7
; 0000 010E     PORTF = (1 << 0) | (1 << 2) | (1 << 4);
; 0000 010F     DDRF  = (1 << 3);
	LDI  R30,LOW(8)
	CALL SUBOPT_0x4
; 0000 0110     delay_us(15);
; 0000 0111     if (!(PINF & (1 << 2))) mask |= (1U << 1);
	SBIS 0x0,2
	ORI  R20,LOW(2)
; 0000 0112     if (!(PINF & (1 << 4))) mask |= (1U << 4);
	SBIS 0x0,4
	ORI  R20,LOW(16)
; 0000 0113     if (!(PINF & (1 << 0))) mask |= (1U << 7);
	SBIS 0x0,0
	ORI  R20,LOW(128)
; 0000 0114     DDRF  = 0x00;
	CALL SUBOPT_0x5
; 0000 0115 
; 0000 0116     // Buoc 3: Keo Cot 3 (PF5) xuong 0 -> K2, K5, K8
; 0000 0117     PORTF = (1 << 0) | (1 << 2) | (1 << 4);
; 0000 0118     DDRF  = (1 << 5);
	LDI  R30,LOW(32)
	CALL SUBOPT_0x4
; 0000 0119     delay_us(15);
; 0000 011A     if (!(PINF & (1 << 2))) mask |= (1U << 2);
	SBIS 0x0,2
	ORI  R20,LOW(4)
; 0000 011B     if (!(PINF & (1 << 4))) mask |= (1U << 5);
	SBIS 0x0,4
	ORI  R20,LOW(32)
; 0000 011C     if (!(PINF & (1 << 0))) mask |= (1U << 8);
	SBIS 0x0,0
	ORI  R21,HIGH(256)
; 0000 011D     DDRF  = 0x00;
	LDI  R30,LOW(0)
	STS  97,R30
; 0000 011E 
; 0000 011F     PORTF   = 0x00;
	CALL SUBOPT_0x6
; 0000 0120     DDRF    = 0xFF;
; 0000 0121     PORTA.7 = saved_pa7;
	CPI  R16,0
	BRNE _0x32
	CBI  0x1B,7
	RJMP _0x33
_0x32:
	SBI  0x1B,7
_0x33:
; 0000 0122     SREG    = saved_sreg;
	OUT  0x3F,R17
; 0000 0123 
; 0000 0124     if (mask == 0 || (mask & (mask - 1)) != 0) return 0;
	CLR  R0
	CP   R0,R20
	CPC  R0,R21
	BREQ _0x35
	MOVW R30,R20
	SBIW R30,1
	AND  R30,R20
	AND  R31,R21
	SBIW R30,0
	BREQ _0x34
_0x35:
	LDI  R30,LOW(0)
	CALL __LOADLOCR6
	RJMP _0x20C0010
; 0000 0125 
; 0000 0126     for (i = 0; i < 9; ++i) {
_0x34:
	LDI  R19,LOW(0)
_0x38:
	CPI  R19,9
	BRSH _0x39
; 0000 0127         if (mask & (1U << i)) return (i + 1);
	MOV  R30,R19
	LDI  R26,LOW(1)
	LDI  R27,HIGH(1)
	CALL __LSLW12
	AND  R30,R20
	AND  R31,R21
	SBIW R30,0
	BREQ _0x3A
	MOV  R30,R19
	SUBI R30,-LOW(1)
	CALL __LOADLOCR6
	RJMP _0x20C0010
; 0000 0128     }
_0x3A:
	SUBI R19,-LOW(1)
	RJMP _0x38
_0x39:
; 0000 0129     return 0;
	LDI  R30,LOW(0)
	CALL __LOADLOCR6
	RJMP _0x20C0010
; 0000 012A }
; .FEND
;
;void input_update(void) {
; 0000 012C void input_update(void) {
_input_update:
; .FSTART _input_update
; 0000 012D     unsigned char button = 0;
; 0000 012E 
; 0000 012F     if (!BT1)      button = 1;
	ST   -Y,R17
;	button -> R17
	LDI  R17,0
	SBIC 0x16,2
	RJMP _0x3B
	LDI  R17,LOW(1)
; 0000 0130     else if (!BT2) button = 2;
	RJMP _0x3C
_0x3B:
	SBIC 0x16,3
	RJMP _0x3D
	LDI  R17,LOW(2)
; 0000 0131     else if (!BT3) button = 3;
	RJMP _0x3E
_0x3D:
	SBIS 0x16,0
	LDI  R17,LOW(3)
; 0000 0132 
; 0000 0133     btn_event = press_event(&button_filter, button);
_0x3E:
_0x3C:
	LDI  R30,LOW(_button_filter_G000)
	LDI  R31,HIGH(_button_filter_G000)
	ST   -Y,R31
	ST   -Y,R30
	MOV  R26,R17
	RCALL _press_event_G000
	MOV  R5,R30
; 0000 0134 
; 0000 0135     if (btn_event == 2 || btn_event == 3) {
	LDI  R30,LOW(2)
	CP   R30,R5
	BREQ _0x41
	LDI  R30,LOW(3)
	CP   R30,R5
	BRNE _0x40
_0x41:
; 0000 0136         repeat_ticks = INPUT_REPEAT_DELAY;
	LDI  R30,LOW(20)
	RJMP _0x197
; 0000 0137     } else if (button == button_filter.stable &&
_0x40:
; 0000 0138                (button == 2 || button == 3)) {
	__GETB1MN _button_filter_G000,1
	CP   R30,R17
	BRNE _0x45
	CPI  R17,2
	BREQ _0x46
	CPI  R17,3
	BRNE _0x45
_0x46:
	RJMP _0x48
_0x45:
	RJMP _0x44
_0x48:
; 0000 0139         if (--repeat_ticks == 0) {
	LDS  R30,_repeat_ticks_G000
	SUBI R30,LOW(1)
	STS  _repeat_ticks_G000,R30
	CPI  R30,0
	BRNE _0x49
; 0000 013A             btn_event = button;
	MOV  R5,R17
; 0000 013B             repeat_ticks = INPUT_REPEAT_STEP;
	LDI  R30,LOW(5)
_0x197:
	STS  _repeat_ticks_G000,R30
; 0000 013C         }
; 0000 013D     }
_0x49:
; 0000 013E 
; 0000 013F     key_event = press_event(&keypad_filter, keypad_scan());
_0x44:
	LDI  R30,LOW(_keypad_filter_G000)
	LDI  R31,HIGH(_keypad_filter_G000)
	ST   -Y,R31
	ST   -Y,R30
	RCALL _keypad_scan
	MOV  R26,R30
	RCALL _press_event_G000
	MOV  R4,R30
; 0000 0140 }
	RJMP _0x20C0012
; .FEND
;
;void handle_keypad(void) {
; 0000 0142 void handle_keypad(void) {
_handle_keypad:
; .FSTART _handle_keypad
; 0000 0143     unsigned char key = key_event;
; 0000 0144     key_event = 0;
	ST   -Y,R17
;	key -> R17
	MOV  R17,R4
	CLR  R4
; 0000 0145 
; 0000 0146     if (key == 9) {
	CPI  R17,9
	BRNE _0x4A
; 0000 0147         game_reset();
	RCALL _game_reset
; 0000 0148         return;
	RJMP _0x20C0012
; 0000 0149     }
; 0000 014A 
; 0000 014B     if (game_state != ST_AIM) return;
_0x4A:
	TST  R9
	BRNE _0x20C0012
; 0000 014C 
; 0000 014D     switch (key) {
	MOV  R30,R17
	LDI  R31,0
; 0000 014E         case 1: case 2: case 3:
	CPI  R30,LOW(0x1)
	LDI  R26,HIGH(0x1)
	CPC  R31,R26
	BREQ _0x50
	CPI  R30,LOW(0x2)
	LDI  R26,HIGH(0x2)
	CPC  R31,R26
	BRNE _0x51
_0x50:
	RJMP _0x52
_0x51:
	CPI  R30,LOW(0x3)
	LDI  R26,HIGH(0x3)
	CPC  R31,R26
	BRNE _0x53
_0x52:
; 0000 014F             power_lvl = key;
	STS  _power_lvl,R17
; 0000 0150             break;
	RJMP _0x4E
; 0000 0151 
; 0000 0152         case 4: case 5: case 6:
_0x53:
	CPI  R30,LOW(0x4)
	LDI  R26,HIGH(0x4)
	CPC  R31,R26
	BREQ _0x55
	CPI  R30,LOW(0x5)
	LDI  R26,HIGH(0x5)
	CPC  R31,R26
	BRNE _0x56
_0x55:
	RJMP _0x57
_0x56:
	CPI  R30,LOW(0x6)
	LDI  R26,HIGH(0x6)
	CPC  R31,R26
	BRNE _0x58
_0x57:
; 0000 0153             map_load(key - 3);
	MOV  R26,R17
	SUBI R26,LOW(3)
	RCALL _map_load
; 0000 0154             break;
	RJMP _0x4E
; 0000 0155 
; 0000 0156         case 7:
_0x58:
	CPI  R30,LOW(0x7)
	LDI  R26,HIGH(0x7)
	CPC  R31,R26
	BRNE _0x5A
; 0000 0157             auto_mode = !auto_mode;
	MOV  R30,R8
	CALL __LNEGB1
	MOV  R8,R30
; 0000 0158             auto_reset_counters();
	RCALL _auto_reset_counters
; 0000 0159             state_timer = 0;
	LDI  R30,LOW(0)
	STS  _state_timer,R30
; 0000 015A             break;
	RJMP _0x4E
; 0000 015B 
; 0000 015C         default:
_0x5A:
; 0000 015D             return;
	RJMP _0x20C0012
; 0000 015E     }
_0x4E:
; 0000 015F 
; 0000 0160     lcd_dirty = glcd_dirty = 1;
	LDI  R30,LOW(1)
	MOV  R6,R30
	MOV  R7,R30
; 0000 0161 }
_0x20C0012:
	LD   R17,Y+
	RET
; .FEND
;
;
;// NHOM 3: TINH TOAN VAT LY & VA CHAM
;#define PHYSICS_MIN_ANGLE_DEG        15
;#define PHYSICS_MAX_ANGLE_DEG        75
;#define TARGET_MOVE_INTERVAL_TICKS   3
;#define PHYSICS_MAX_FLIGHT_TICKS     500
;#define PHYSICS_SUBSTEPS_PER_TICK    4
;#define PHYSICS_EPSILON              0.0001f
;#define COLLISION_SEPARATION_PX      0.001f
;
;#define COLLISION_NONE               0
;#define COLLISION_HIT                1
;#define COLLISION_MISS               2
;#define COLLISION_BOUNCE             3
;
;static int previous_target_y;
;static unsigned char target_move_ticks = 0;
;static unsigned char flight_result = COLLISION_NONE;
;static unsigned int flight_ticks = 0;
;
;void map_load(unsigned char id) {
; 0000 0177 void map_load(unsigned char id) {
_map_load:
; .FSTART _map_load
; 0000 0178     unsigned char i;
; 0000 0179 
; 0000 017A     if (id < 1 || id > 3) return;
	ST   -Y,R26
	ST   -Y,R17
;	id -> Y+1
;	i -> R17
	LDD  R26,Y+1
	CPI  R26,LOW(0x1)
	BRLO _0x5C
	CPI  R26,LOW(0x4)
	BRLO _0x5B
_0x5C:
	RJMP _0x20C0011
; 0000 017B     i = id - 1;
_0x5B:
	LDD  R30,Y+1
	SUBI R30,LOW(1)
	MOV  R17,R30
; 0000 017C 
; 0000 017D     current_map.has_wall     = MAPS[i].has_wall;
	CALL SUBOPT_0x7
	LPM  R0,Z
	STS  _current_map,R0
; 0000 017E     current_map.wall_x       = MAPS[i].wall_x;
	CALL SUBOPT_0x7
	ADIW R30,1
	CALL __GETW1PF
	__PUTW1MN _current_map,1
; 0000 017F     current_map.wall_y       = MAPS[i].wall_y;
	CALL SUBOPT_0x7
	ADIW R30,3
	CALL __GETW1PF
	__PUTW1MN _current_map,3
; 0000 0180     current_map.wall_w       = MAPS[i].wall_w;
	CALL SUBOPT_0x7
	ADIW R30,5
	CALL __GETW1PF
	__PUTW1MN _current_map,5
; 0000 0181     current_map.wall_h       = MAPS[i].wall_h;
	CALL SUBOPT_0x7
	ADIW R30,7
	CALL __GETW1PF
	__PUTW1MN _current_map,7
; 0000 0182     current_map.basket_x     = MAPS[i].basket_x;
	CALL SUBOPT_0x7
	ADIW R30,9
	CALL __GETW1PF
	__PUTW1MN _current_map,9
; 0000 0183     current_map.basket_w     = MAPS[i].basket_w;
	CALL SUBOPT_0x7
	ADIW R30,11
	CALL __GETW1PF
	__PUTW1MN _current_map,11
; 0000 0184     current_map.basket_h     = MAPS[i].basket_h;
	CALL SUBOPT_0x7
	ADIW R30,13
	CALL __GETW1PF
	__PUTW1MN _current_map,13
; 0000 0185     current_map.basket_min_y = MAPS[i].basket_min_y;
	CALL SUBOPT_0x7
	ADIW R30,15
	CALL __GETW1PF
	__PUTW1MN _current_map,15
; 0000 0186     current_map.basket_max_y = MAPS[i].basket_max_y;
	CALL SUBOPT_0x7
	ADIW R30,17
	CALL __GETW1PF
	__PUTW1MN _current_map,17
; 0000 0187     current_map.is_moving    = MAPS[i].is_moving;
	CALL SUBOPT_0x7
	ADIW R30,19
	LPM  R0,Z
	__PUTBR0MN _current_map,19
; 0000 0188 
; 0000 0189     map_id = id;
	LDD  R11,Y+1
; 0000 018A     target_y = current_map.basket_min_y;
	CALL SUBOPT_0x8
	CALL SUBOPT_0x9
; 0000 018B     target_dir = 1;
	LDI  R30,LOW(1)
	STS  _target_dir,R30
; 0000 018C     previous_target_y = target_y;
	CALL SUBOPT_0xA
; 0000 018D     target_move_ticks = 0;
	STS  _target_move_ticks_G000,R30
; 0000 018E 
; 0000 018F     flight_result = COLLISION_NONE;
	LDI  R30,LOW(0)
	CALL SUBOPT_0xB
; 0000 0190     flight_ticks = 0;
; 0000 0191     ball_x = CANNON_X;
	CALL SUBOPT_0x0
; 0000 0192     ball_y = CANNON_Y;
; 0000 0193     vx = 0.0f;
; 0000 0194     vy = 0.0f;
; 0000 0195 
; 0000 0196     lcd_dirty = 1;
	CALL SUBOPT_0x3
; 0000 0197     glcd_dirty = 1;
; 0000 0198 }
_0x20C0011:
	LDD  R17,Y+0
	ADIW R28,2
	RET
; .FEND
;
;void physics_set_angle(int delta) {
; 0000 019A void physics_set_angle(int delta) {
_physics_set_angle:
; .FSTART _physics_set_angle
; 0000 019B     long next_angle;
; 0000 019C 
; 0000 019D     next_angle = (long)angle + delta;
	ST   -Y,R27
	ST   -Y,R26
	SBIW R28,4
;	delta -> Y+4
;	next_angle -> Y+0
	MOVW R26,R12
	CALL __CWD2
	LDD  R30,Y+4
	LDD  R31,Y+4+1
	CALL SUBOPT_0xC
	CALL SUBOPT_0xD
; 0000 019E     if (next_angle < PHYSICS_MIN_ANGLE_DEG)
	CALL SUBOPT_0xE
	__CPD2N 0xF
	BRGE _0x5E
; 0000 019F         next_angle = PHYSICS_MIN_ANGLE_DEG;
	__GETD1N 0xF
	CALL SUBOPT_0xD
; 0000 01A0     if (next_angle > PHYSICS_MAX_ANGLE_DEG)
_0x5E:
	CALL SUBOPT_0xE
	__CPD2N 0x4C
	BRLT _0x5F
; 0000 01A1         next_angle = PHYSICS_MAX_ANGLE_DEG;
	__GETD1N 0x4B
	CALL SUBOPT_0xD
; 0000 01A2 
; 0000 01A3     if (angle != (int)next_angle) {
_0x5F:
	LD   R30,Y
	LDD  R31,Y+1
	CP   R30,R12
	CPC  R31,R13
	BREQ _0x60
; 0000 01A4         angle = (int)next_angle;
	__GETWRS 12,13,0
; 0000 01A5         lcd_dirty = 1;
	CALL SUBOPT_0x3
; 0000 01A6         glcd_dirty = 1;
; 0000 01A7     }
; 0000 01A8 }
_0x60:
_0x20C0010:
	ADIW R28,6
	RET
; .FEND
;
;void physics_launch_ball(void) {
; 0000 01AA void physics_launch_ball(void) {
_physics_launch_ball:
; .FSTART _physics_launch_ball
; 0000 01AB     float theta, speed, cosine, sine;
; 0000 01AC 
; 0000 01AD     physics_set_angle(0);
	SBIW R28,16
;	theta -> Y+12
;	speed -> Y+8
;	cosine -> Y+4
;	sine -> Y+0
	LDI  R26,LOW(0)
	LDI  R27,0
	RCALL _physics_set_angle
; 0000 01AE     if (power_lvl < 1 || power_lvl > 3) {
	LDS  R26,_power_lvl
	CPI  R26,LOW(0x1)
	BRLO _0x62
	CPI  R26,LOW(0x4)
	BRLO _0x61
_0x62:
; 0000 01AF         power_lvl = 2;
	LDI  R30,LOW(2)
	STS  _power_lvl,R30
; 0000 01B0         lcd_dirty = 1;
	LDI  R30,LOW(1)
	MOV  R7,R30
; 0000 01B1     }
; 0000 01B2 
; 0000 01B3     theta = angle * (3.14159265358979323846f / 180.0f);
_0x61:
	MOVW R30,R12
	CALL SUBOPT_0xF
	__GETD2N 0x3C8EFA35
	CALL SUBOPT_0x10
; 0000 01B4     cosine = (float)cos(theta);
	CALL SUBOPT_0x11
	CALL _cos
	__PUTD1S 4
; 0000 01B5     sine = (float)sin(theta);
	CALL SUBOPT_0x12
	CALL SUBOPT_0xD
; 0000 01B6     speed = V0_TABLE[power_lvl];
	LDS  R30,_power_lvl
	LDI  R26,LOW(_V0_TABLE*2)
	LDI  R27,HIGH(_V0_TABLE*2)
	LDI  R31,0
	CALL __LSLW2
	ADD  R30,R26
	ADC  R31,R27
	CALL __GETD1PF
	__PUTD1S 8
; 0000 01B7 
; 0000 01B8     ball_x = CANNON_X + BARREL_LEN * cosine;
	CALL SUBOPT_0x13
	CALL SUBOPT_0x14
	CALL SUBOPT_0x15
	CALL SUBOPT_0x16
; 0000 01B9     ball_y = CANNON_Y + BARREL_LEN * sine;
	CALL SUBOPT_0x17
	CALL SUBOPT_0x14
	CALL SUBOPT_0x18
	CALL SUBOPT_0x19
; 0000 01BA     vx = speed * cosine;
	CALL SUBOPT_0x13
	CALL SUBOPT_0x1A
	CALL SUBOPT_0x1B
; 0000 01BB     vy = speed * sine;
	CALL SUBOPT_0x17
	CALL SUBOPT_0x1A
	CALL SUBOPT_0x1C
; 0000 01BC 
; 0000 01BD     previous_target_y = target_y;
	CALL SUBOPT_0xA
; 0000 01BE     flight_result = COLLISION_NONE;
	CALL SUBOPT_0xB
; 0000 01BF     flight_ticks = 0;
; 0000 01C0     glcd_dirty = 1;
	LDI  R30,LOW(1)
	MOV  R6,R30
; 0000 01C1 }
	ADIW R28,16
	RET
; .FEND
;
;void physics_update_target(void) {
; 0000 01C3 void physics_update_target(void) {
_physics_update_target:
; .FSTART _physics_update_target
; 0000 01C4     previous_target_y = target_y;
	LDS  R30,_target_y
	LDS  R31,_target_y+1
	STS  _previous_target_y_G000,R30
	STS  _previous_target_y_G000+1,R31
; 0000 01C5 
; 0000 01C6     if (!current_map.is_moving) return;
	__GETB1MN _current_map,19
	CPI  R30,0
	BRNE _0x64
	RET
; 0000 01C7     if (++target_move_ticks < TARGET_MOVE_INTERVAL_TICKS) return;
_0x64:
	LDS  R26,_target_move_ticks_G000
	SUBI R26,-LOW(1)
	STS  _target_move_ticks_G000,R26
	CPI  R26,LOW(0x3)
	BRSH _0x65
	RET
; 0000 01C8 
; 0000 01C9     target_move_ticks = 0;
_0x65:
	LDI  R30,LOW(0)
	STS  _target_move_ticks_G000,R30
; 0000 01CA     target_y += target_dir;
	LDS  R30,_target_dir
	LDI  R31,0
	SBRC R30,7
	SER  R31
	CALL SUBOPT_0x1D
	ADD  R30,R26
	ADC  R31,R27
	CALL SUBOPT_0x9
; 0000 01CB 
; 0000 01CC     if (target_y >= current_map.basket_max_y) {
	__GETW1MN _current_map,17
	CALL SUBOPT_0x1D
	CP   R26,R30
	CPC  R27,R31
	BRLT _0x66
; 0000 01CD         target_y = current_map.basket_max_y;
	__GETW1MN _current_map,17
	CALL SUBOPT_0x9
; 0000 01CE         target_dir = -1;
	LDI  R30,LOW(255)
	RJMP _0x198
; 0000 01CF     } else if (target_y <= current_map.basket_min_y) {
_0x66:
	CALL SUBOPT_0x8
	CALL SUBOPT_0x1D
	CP   R30,R26
	CPC  R31,R27
	BRLT _0x68
; 0000 01D0         target_y = current_map.basket_min_y;
	CALL SUBOPT_0x8
	CALL SUBOPT_0x9
; 0000 01D1         target_dir = 1;
	LDI  R30,LOW(1)
_0x198:
	STS  _target_dir,R30
; 0000 01D2     }
; 0000 01D3 
; 0000 01D4     glcd_dirty = 1;
_0x68:
_0x20C000F:
	LDI  R30,LOW(1)
	MOV  R6,R30
; 0000 01D5 }
	RET
; .FEND
;
;static float abs_float(float x) {
; 0000 01D7 static float abs_float(float x) {
_abs_float_G000:
; .FSTART _abs_float_G000
; 0000 01D8     return x < 0.0f ? -x : x;
	CALL __PUTPARD2
;	x -> Y+0
	LDD  R26,Y+3
	TST  R26
	BRPL _0x69
	CALL SUBOPT_0x17
	CALL __ANEGF1
	RJMP _0x6A
_0x69:
	CALL SUBOPT_0x17
_0x6A:
	ADIW R28,4
	RET
; 0000 01D9 }
; .FEND
;
;static void consider_collision(
; 0000 01DC     float fraction, unsigned char kind,
; 0000 01DD     signed char normal_x, signed char normal_y,
; 0000 01DE     float *best_fraction, unsigned char *best_kind,
; 0000 01DF     signed char *best_x, signed char *best_y)
; 0000 01E0 {
_consider_collision_G000:
; .FSTART _consider_collision_G000
; 0000 01E1     if (fraction < 0.0f || fraction > 1.0f) return;
	ST   -Y,R27
	ST   -Y,R26
;	fraction -> Y+11
;	kind -> Y+10
;	normal_x -> Y+9
;	normal_y -> Y+8
;	*best_fraction -> Y+6
;	*best_kind -> Y+4
;	*best_x -> Y+2
;	*best_y -> Y+0
	LDD  R26,Y+14
	TST  R26
	BRMI _0x6D
	CALL SUBOPT_0x1E
	__GETD1N 0x3F800000
	CALL __CMPF12
	BREQ PC+3
	BRCS PC+2
	RJMP _0x6D
	RJMP _0x6C
_0x6D:
	RJMP _0x20C000E
; 0000 01E2 
; 0000 01E3     if (fraction < *best_fraction - PHYSICS_EPSILON) {
_0x6C:
	LDD  R26,Y+6
	LDD  R27,Y+6+1
	CALL __GETD1P
	CALL SUBOPT_0x1F
	CALL SUBOPT_0x20
	CALL SUBOPT_0x1E
	CALL __CMPF12
	BRSH _0x6F
; 0000 01E4         *best_fraction = fraction;
	__GETD1S 11
	LDD  R26,Y+6
	LDD  R27,Y+6+1
	CALL __PUTDP1
; 0000 01E5         *best_kind = kind;
	LDD  R30,Y+10
	LDD  R26,Y+4
	LDD  R27,Y+4+1
	ST   X,R30
; 0000 01E6         *best_x = normal_x;
	LDD  R30,Y+9
	LDD  R26,Y+2
	LDD  R27,Y+2+1
	ST   X,R30
; 0000 01E7         *best_y = normal_y;
	RJMP _0x199
; 0000 01E8     } else if (abs_float(fraction - *best_fraction) <= PHYSICS_EPSILON &&
_0x6F:
; 0000 01E9                kind == COLLISION_BOUNCE && *best_kind == COLLISION_BOUNCE) {
	LDD  R26,Y+6
	LDD  R27,Y+6+1
	CALL __GETD1P
	CALL SUBOPT_0x1E
	CALL SUBOPT_0x20
	MOVW R26,R30
	MOVW R24,R22
	RCALL _abs_float_G000
	CALL SUBOPT_0x1F
	CALL __CMPF12
	BREQ PC+3
	BRCS PC+2
	RJMP _0x72
	LDD  R26,Y+10
	CPI  R26,LOW(0x3)
	BRNE _0x72
	LDD  R26,Y+4
	LDD  R27,Y+4+1
	LD   R26,X
	CPI  R26,LOW(0x3)
	BREQ _0x73
_0x72:
	RJMP _0x71
_0x73:
; 0000 01EA         if (normal_x != 0) *best_x = normal_x;
	LDD  R30,Y+9
	CPI  R30,0
	BREQ _0x74
	LDD  R26,Y+2
	LDD  R27,Y+2+1
	ST   X,R30
; 0000 01EB         if (normal_y != 0) *best_y = normal_y;
_0x74:
	LDD  R30,Y+8
	CPI  R30,0
	BREQ _0x75
_0x199:
	LDD  R30,Y+8
	LD   R26,Y
	LDD  R27,Y+1
	ST   X,R30
; 0000 01EC     }
_0x75:
; 0000 01ED }
_0x71:
_0x20C000E:
	ADIW R28,15
	RET
; .FEND
;
;static void physics_advance_substep(float duration, float tick_fraction) {
; 0000 01EF static void physics_advance_substep(float duration, float tick_fraction) {
_physics_advance_substep_G000:
; .FSTART _physics_advance_substep_G000
; 0000 01F0     float remaining, end_x, end_y, dx, dy, fraction, other;
; 0000 01F1     float best, consumed, left, right, bottom, top;
; 0000 01F2     float bx_left, bx_right, by_bot, by_top;
; 0000 01F3     float box_left, box_right, box_bottom, box_top;
; 0000 01F4     float target_cx, target_cy, hit_r, dist_x, dist_y;
; 0000 01F5     unsigned char kind, contacts;
; 0000 01F6     signed char normal_x, normal_y;
; 0000 01F7 
; 0000 01F8     remaining = duration;
	CALL __PUTPARD2
	SBIW R28,63
	SBIW R28,41
	CALL __SAVELOCR4
;	duration -> Y+112
;	tick_fraction -> Y+108
;	remaining -> Y+104
;	end_x -> Y+100
;	end_y -> Y+96
;	dx -> Y+92
;	dy -> Y+88
;	fraction -> Y+84
;	other -> Y+80
;	best -> Y+76
;	consumed -> Y+72
;	left -> Y+68
;	right -> Y+64
;	bottom -> Y+60
;	top -> Y+56
;	bx_left -> Y+52
;	bx_right -> Y+48
;	by_bot -> Y+44
;	by_top -> Y+40
;	box_left -> Y+36
;	box_right -> Y+32
;	box_bottom -> Y+28
;	box_top -> Y+24
;	target_cx -> Y+20
;	target_cy -> Y+16
;	hit_r -> Y+12
;	dist_x -> Y+8
;	dist_y -> Y+4
;	kind -> R17
;	contacts -> R16
;	normal_x -> R19
;	normal_y -> R18
	__GETD1SX 112
	CALL SUBOPT_0x21
; 0000 01F9     contacts = 0;
	LDI  R16,LOW(0)
; 0000 01FA 
; 0000 01FB     while (remaining > PHYSICS_EPSILON && flight_result == COLLISION_NONE) {
_0x76:
	CALL SUBOPT_0x22
	CALL SUBOPT_0x23
	BREQ PC+2
	BRCC PC+2
	RJMP _0x79
	LDS  R26,_flight_result_G000
	CPI  R26,LOW(0x0)
	BREQ _0x7A
_0x79:
	RJMP _0x78
_0x7A:
; 0000 01FC         end_x = ball_x + vx * remaining;
	CALL SUBOPT_0x24
	LDS  R26,_vx
	LDS  R27,_vx+1
	LDS  R24,_vx+2
	LDS  R25,_vx+3
	CALL SUBOPT_0x25
	__PUTD1SX 100
; 0000 01FD         end_y = ball_y + vy * remaining - 0.5f * GRAVITY * remaining * remaining;
	CALL SUBOPT_0x24
	CALL SUBOPT_0x26
	CALL SUBOPT_0x27
	PUSH R23
	PUSH R22
	PUSH R31
	PUSH R30
	CALL SUBOPT_0x24
	__GETD2N 0x3D947AE1
	CALL __MULF12
	CALL SUBOPT_0x22
	CALL __MULF12
	POP  R26
	POP  R27
	POP  R24
	POP  R25
	CALL SUBOPT_0x20
	__PUTD1SX 96
; 0000 01FE         dx = end_x - ball_x;
	CALL SUBOPT_0x28
	CALL SUBOPT_0x29
	CALL __SUBF12
	__PUTD1SX 92
; 0000 01FF         dy = end_y - ball_y;
	CALL SUBOPT_0x2A
	CALL SUBOPT_0x2B
	CALL __SUBF12
	__PUTD1SX 88
; 0000 0200 
; 0000 0201         best = 2.0f;
	__GETD1N 0x40000000
	__PUTD1SX 76
; 0000 0202         kind = COLLISION_NONE;
	LDI  R17,LOW(0)
; 0000 0203         normal_x = 0;
	LDI  R19,LOW(0)
; 0000 0204         normal_y = 0;
	LDI  R18,LOW(0)
; 0000 0205 
; 0000 0206         if (dx < -PHYSICS_EPSILON)
	CALL SUBOPT_0x2C
	CALL SUBOPT_0x2D
	BRSH _0x7B
; 0000 0207             consider_collision(-ball_x / dx, COLLISION_BOUNCE, 1, 0,
; 0000 0208                 &best, &kind, &normal_x, &normal_y);
	CALL SUBOPT_0x2E
	CALL __ANEGF1
	CALL SUBOPT_0x2F
	CALL SUBOPT_0x30
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R17
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R19
	IN   R26,SPL
	IN   R27,SPH
	PUSH R18
	RCALL _consider_collision_G000
	POP  R18
	POP  R19
	POP  R17
; 0000 0209 
; 0000 020A         if (dx > PHYSICS_EPSILON)
_0x7B:
	CALL SUBOPT_0x31
	BREQ PC+2
	BRCC PC+2
	RJMP _0x7C
; 0000 020B             consider_collision((SCREEN_W - 1 - ball_x) / dx,
; 0000 020C                 COLLISION_BOUNCE, -1, 0, &best, &kind, &normal_x, &normal_y);
	CALL SUBOPT_0x28
	__GETD1N 0x42A60000
	CALL __SUBF12
	CALL SUBOPT_0x2F
	CALL SUBOPT_0x32
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R17
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R19
	IN   R26,SPL
	IN   R27,SPH
	PUSH R18
	RCALL _consider_collision_G000
	POP  R18
	POP  R19
	POP  R17
; 0000 020D 
; 0000 020E         if (dy > PHYSICS_EPSILON)
_0x7C:
	CALL SUBOPT_0x33
	CALL SUBOPT_0x23
	BREQ PC+2
	BRCC PC+2
	RJMP _0x7D
; 0000 020F             consider_collision((SCREEN_H - 1 - ball_y) / dy,
; 0000 0210                 COLLISION_BOUNCE, 0, -1, &best, &kind, &normal_x, &normal_y);
	CALL SUBOPT_0x2A
	__GETD1N 0x423C0000
	CALL SUBOPT_0x34
	CALL SUBOPT_0x35
	CALL SUBOPT_0x36
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R17
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R19
	IN   R26,SPL
	IN   R27,SPH
	PUSH R18
	RCALL _consider_collision_G000
	POP  R18
	POP  R19
	POP  R17
; 0000 0211 
; 0000 0212         if (dy < -PHYSICS_EPSILON)
_0x7D:
	CALL SUBOPT_0x37
	BRSH _0x7E
; 0000 0213             consider_collision(-ball_y / dy, COLLISION_MISS, 0, 0,
; 0000 0214                 &best, &kind, &normal_x, &normal_y);
	CALL SUBOPT_0x38
	CALL __ANEGF1
	MOVW R26,R30
	MOVW R24,R22
	__GETD1SX 88
	CALL __DIVF21
	CALL __PUTPARD1
	LDI  R30,LOW(2)
	ST   -Y,R30
	LDI  R30,LOW(0)
	ST   -Y,R30
	CALL SUBOPT_0x39
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R17
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R19
	IN   R26,SPL
	IN   R27,SPH
	PUSH R18
	RCALL _consider_collision_G000
	POP  R18
	POP  R19
	POP  R17
; 0000 0215 
; 0000 0216         if (current_map.has_wall) {
_0x7E:
	LDS  R30,_current_map
	CPI  R30,0
	BRNE PC+2
	RJMP _0x7F
; 0000 0217             left   = current_map.wall_x;
	__GETW1MN _current_map,1
	CALL SUBOPT_0xF
	__PUTD1SX 68
; 0000 0218             right  = left + current_map.wall_w;
	__GETW1MN _current_map,5
	__GETD2SX 68
	CALL SUBOPT_0xF
	CALL __ADDF12
	__PUTD1SX 64
; 0000 0219             bottom = current_map.wall_y;
	__GETW1MN _current_map,3
	CALL SUBOPT_0xF
	__PUTD1S 60
; 0000 021A             top    = bottom + current_map.wall_h;
	__GETW1MN _current_map,7
	__GETD2S 60
	CALL SUBOPT_0xF
	CALL __ADDF12
	__PUTD1S 56
; 0000 021B 
; 0000 021C             if (dx > PHYSICS_EPSILON) {
	CALL SUBOPT_0x31
	BREQ PC+2
	BRCC PC+2
	RJMP _0x80
; 0000 021D                 fraction = (left - ball_x) / dx;
	CALL SUBOPT_0x28
	CALL SUBOPT_0x3A
	CALL SUBOPT_0x3B
; 0000 021E                 other = ball_y + dy * fraction;
	CALL SUBOPT_0x3C
; 0000 021F                 if (other >= bottom && other <= top)
	BRLO _0x82
	CALL SUBOPT_0x3D
	BREQ PC+3
	BRCS PC+2
	RJMP _0x82
	RJMP _0x83
_0x82:
	RJMP _0x81
_0x83:
; 0000 0220                     consider_collision(fraction, COLLISION_BOUNCE, -1, 0,
; 0000 0221                         &best, &kind, &normal_x, &normal_y);
	CALL SUBOPT_0x3E
	CALL SUBOPT_0x32
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R17
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R19
	IN   R26,SPL
	IN   R27,SPH
	PUSH R18
	RCALL _consider_collision_G000
	POP  R18
	POP  R19
	POP  R17
; 0000 0222             }
_0x81:
; 0000 0223 
; 0000 0224             if (dx < -PHYSICS_EPSILON) {
_0x80:
	CALL SUBOPT_0x2C
	CALL SUBOPT_0x2D
	BRSH _0x84
; 0000 0225                 fraction = (right - ball_x) / dx;
	CALL SUBOPT_0x28
	CALL SUBOPT_0x3F
	CALL SUBOPT_0x3B
; 0000 0226                 other = ball_y + dy * fraction;
	CALL SUBOPT_0x3C
; 0000 0227                 if (other >= bottom && other <= top)
	BRLO _0x86
	CALL SUBOPT_0x3D
	BREQ PC+3
	BRCS PC+2
	RJMP _0x86
	RJMP _0x87
_0x86:
	RJMP _0x85
_0x87:
; 0000 0228                     consider_collision(fraction, COLLISION_BOUNCE, 1, 0,
; 0000 0229                         &best, &kind, &normal_x, &normal_y);
	CALL SUBOPT_0x3E
	CALL SUBOPT_0x30
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R17
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R19
	IN   R26,SPL
	IN   R27,SPH
	PUSH R18
	RCALL _consider_collision_G000
	POP  R18
	POP  R19
	POP  R17
; 0000 022A             }
_0x85:
; 0000 022B 
; 0000 022C             if (dy < -PHYSICS_EPSILON) {
_0x84:
	CALL SUBOPT_0x37
	BRSH _0x88
; 0000 022D                 fraction = (top - ball_y) / dy;
	CALL SUBOPT_0x2A
	__GETD1S 56
	CALL SUBOPT_0x34
	CALL SUBOPT_0x40
; 0000 022E                 other = ball_x + dx * fraction;
	CALL SUBOPT_0x41
; 0000 022F                 if (other >= left && other <= right)
	BRLO _0x8A
	CALL SUBOPT_0x42
	BREQ PC+3
	BRCS PC+2
	RJMP _0x8A
	RJMP _0x8B
_0x8A:
	RJMP _0x89
_0x8B:
; 0000 0230                     consider_collision(fraction, COLLISION_BOUNCE, 0, 1,
; 0000 0231                         &best, &kind, &normal_x, &normal_y);
	CALL SUBOPT_0x3E
	LDI  R30,LOW(0)
	ST   -Y,R30
	LDI  R30,LOW(1)
	CALL SUBOPT_0x39
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R17
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R19
	IN   R26,SPL
	IN   R27,SPH
	PUSH R18
	RCALL _consider_collision_G000
	POP  R18
	POP  R19
	POP  R17
; 0000 0232             }
_0x89:
; 0000 0233 
; 0000 0234             if (dy > PHYSICS_EPSILON) {
_0x88:
	CALL SUBOPT_0x33
	CALL SUBOPT_0x23
	BREQ PC+2
	BRCC PC+2
	RJMP _0x8C
; 0000 0235                 fraction = (bottom - ball_y) / dy;
	CALL SUBOPT_0x2A
	__GETD1S 60
	CALL SUBOPT_0x34
	CALL SUBOPT_0x40
; 0000 0236                 other = ball_x + dx * fraction;
	CALL SUBOPT_0x41
; 0000 0237                 if (other >= left && other <= right)
	BRLO _0x8E
	CALL SUBOPT_0x42
	BREQ PC+3
	BRCS PC+2
	RJMP _0x8E
	RJMP _0x8F
_0x8E:
	RJMP _0x8D
_0x8F:
; 0000 0238                     consider_collision(fraction, COLLISION_BOUNCE, 0, -1,
; 0000 0239                         &best, &kind, &normal_x, &normal_y);
	CALL SUBOPT_0x3E
	CALL SUBOPT_0x36
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R17
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R19
	IN   R26,SPL
	IN   R27,SPH
	PUSH R18
	RCALL _consider_collision_G000
	POP  R18
	POP  R19
	POP  R17
; 0000 023A             }
_0x8D:
; 0000 023B         }
_0x8C:
; 0000 023C 
; 0000 023D         if (!current_map.is_moving) {
_0x7F:
	__GETB1MN _current_map,19
	CPI  R30,0
	BREQ PC+2
	RJMP _0x90
; 0000 023E             // Map 1 & Map 2: Khung chu nhat ho mieng tren (hinh chu U)
; 0000 023F             bx_left  = (float)current_map.basket_x;
	__GETW1MN _current_map,9
	CALL SUBOPT_0xF
	__PUTD1S 52
; 0000 0240             bx_right = (float)((long)current_map.basket_x + current_map.basket_w - 1);
	__GETW2MN _current_map,9
	CALL __CWD2
	__GETW1MN _current_map,11
	CALL __CWD1
	CALL __ADDD21
	__GETD1N 0x1
	CALL __SWAPD12
	CALL __SUBD12
	CALL __CDF1
	__PUTD1S 48
; 0000 0241             by_bot   = (float)target_y;
	LDS  R30,_target_y
	LDS  R31,_target_y+1
	CALL SUBOPT_0xF
	__PUTD1S 44
; 0000 0242             by_top   = (float)((long)target_y + current_map.basket_h);
	CALL SUBOPT_0x1D
	CALL __CWD2
	__GETW1MN _current_map,13
	CALL SUBOPT_0xC
	CALL __CDF1
	__PUTD1S 40
; 0000 0243 
; 0000 0244             // 1. Va cham nay ra voi thanh ngoai va mep tren cua khung chu U
; 0000 0245             if (dx > PHYSICS_EPSILON) {
	CALL SUBOPT_0x31
	BREQ PC+2
	BRCC PC+2
	RJMP _0x91
; 0000 0246                 fraction = ((bx_left - 1.0f) - ball_x) / dx;
	CALL SUBOPT_0x43
	CALL SUBOPT_0x28
	CALL SUBOPT_0x3B
; 0000 0247                 other = ball_y + dy * fraction;
	CALL SUBOPT_0x44
; 0000 0248                 if (other >= by_bot - 1.0f && other <= by_top + 0.5f)
	BRLO _0x93
	CALL SUBOPT_0x45
	BREQ PC+3
	BRCS PC+2
	RJMP _0x93
	RJMP _0x94
_0x93:
	RJMP _0x92
_0x94:
; 0000 0249                     consider_collision(fraction, COLLISION_BOUNCE, -1, 0,
; 0000 024A                         &best, &kind, &normal_x, &normal_y);
	CALL SUBOPT_0x3E
	CALL SUBOPT_0x32
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R17
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R19
	IN   R26,SPL
	IN   R27,SPH
	PUSH R18
	RCALL _consider_collision_G000
	POP  R18
	POP  R19
	POP  R17
; 0000 024B             }
_0x92:
; 0000 024C 
; 0000 024D             if (dx < -PHYSICS_EPSILON) {
_0x91:
	CALL SUBOPT_0x2C
	CALL SUBOPT_0x2D
	BRSH _0x95
; 0000 024E                 fraction = ((bx_right + 1.0f) - ball_x) / dx;
	CALL SUBOPT_0x46
	CALL SUBOPT_0x28
	CALL SUBOPT_0x3B
; 0000 024F                 other = ball_y + dy * fraction;
	CALL SUBOPT_0x44
; 0000 0250                 if (other >= by_bot - 1.0f && other <= by_top + 0.5f)
	BRLO _0x97
	CALL SUBOPT_0x45
	BREQ PC+3
	BRCS PC+2
	RJMP _0x97
	RJMP _0x98
_0x97:
	RJMP _0x96
_0x98:
; 0000 0251                     consider_collision(fraction, COLLISION_BOUNCE, 1, 0,
; 0000 0252                         &best, &kind, &normal_x, &normal_y);
	CALL SUBOPT_0x3E
	CALL SUBOPT_0x30
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R17
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R19
	IN   R26,SPL
	IN   R27,SPH
	PUSH R18
	RCALL _consider_collision_G000
	POP  R18
	POP  R19
	POP  R17
; 0000 0253             }
_0x96:
; 0000 0254 
; 0000 0255             if (dy > PHYSICS_EPSILON) {
_0x95:
	CALL SUBOPT_0x33
	CALL SUBOPT_0x23
	BREQ PC+2
	BRCC PC+2
	RJMP _0x99
; 0000 0256                 fraction = ((by_bot - 1.0f) - ball_y) / dy;
	CALL SUBOPT_0x47
	CALL __SUBF12
	CALL SUBOPT_0x2A
	CALL SUBOPT_0x34
	CALL SUBOPT_0x40
; 0000 0257                 other = ball_x + dx * fraction;
	CALL SUBOPT_0x48
; 0000 0258                 if (other >= bx_left - 1.0f && other <= bx_right + 1.0f)
	CALL SUBOPT_0x49
	BRLO _0x9B
	CALL SUBOPT_0x46
	CALL SUBOPT_0x49
	BREQ PC+3
	BRCS PC+2
	RJMP _0x9B
	RJMP _0x9C
_0x9B:
	RJMP _0x9A
_0x9C:
; 0000 0259                     consider_collision(fraction, COLLISION_BOUNCE, 0, -1,
; 0000 025A                         &best, &kind, &normal_x, &normal_y);
	CALL SUBOPT_0x3E
	CALL SUBOPT_0x36
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R17
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R19
	IN   R26,SPL
	IN   R27,SPH
	PUSH R18
	RCALL _consider_collision_G000
	POP  R18
	POP  R19
	POP  R17
; 0000 025B             }
_0x9A:
; 0000 025C 
; 0000 025D             if (dy < -PHYSICS_EPSILON) {
_0x99:
	CALL SUBOPT_0x37
	BRLO PC+2
	RJMP _0x9D
; 0000 025E                 fraction = ((by_top + 1.0f) - ball_y) / dy;
	CALL SUBOPT_0x4A
	CALL __ADDF12
	CALL SUBOPT_0x2A
	CALL SUBOPT_0x34
	CALL SUBOPT_0x40
; 0000 025F                 other = ball_x + dx * fraction;
	CALL SUBOPT_0x48
; 0000 0260                 if ((other >= bx_left - 1.0f && other <= bx_left + 1.0f) ||
; 0000 0261                     (other >= bx_right - 1.0f && other <= bx_right + 1.0f)) {
	CALL SUBOPT_0x49
	BRLO _0x9F
	__GETD1S 52
	CALL SUBOPT_0x4B
	CALL __ADDF12
	CALL SUBOPT_0x49
	BREQ PC+3
	BRCS PC+2
	RJMP _0x9F
	RJMP _0xA1
_0x9F:
	__GETD1S 48
	CALL SUBOPT_0x4B
	CALL __SUBF12
	CALL SUBOPT_0x49
	BRLO _0xA2
	CALL SUBOPT_0x46
	CALL SUBOPT_0x49
	BREQ PC+3
	BRCS PC+2
	RJMP _0xA2
	RJMP _0xA1
_0xA2:
	RJMP _0x9E
_0xA1:
; 0000 0262                     consider_collision(fraction, COLLISION_BOUNCE, 0, 1,
; 0000 0263                         &best, &kind, &normal_x, &normal_y);
	CALL SUBOPT_0x3E
	LDI  R30,LOW(0)
	ST   -Y,R30
	LDI  R30,LOW(1)
	CALL SUBOPT_0x39
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R17
	IN   R30,SPL
	IN   R31,SPH
	ST   -Y,R31
	ST   -Y,R30
	PUSH R19
	IN   R26,SPL
	IN   R27,SPH
	PUSH R18
	RCALL _consider_collision_G000
	POP  R18
	POP  R19
	POP  R17
; 0000 0264                 }
; 0000 0265             }
_0x9E:
; 0000 0266 
; 0000 0267             // 2. Chi tinh TRUNG khi dan lot qua mieng vao cham mep trong khung
; 0000 0268             box_left   = bx_left + 1.5f;
_0x9D:
	__GETD1S 52
	__GETD2N 0x3FC00000
	CALL __ADDF12
	__PUTD1S 36
; 0000 0269             box_right  = bx_right - 1.6f;
	__GETD1S 48
	__GETD2N 0x3FCCCCCD
	CALL __SUBF12
	__PUTD1S 32
; 0000 026A             box_bottom = by_bot + 1.0f;
	CALL SUBOPT_0x47
	CALL __ADDF12
	__PUTD1S 28
; 0000 026B             box_top    = by_top - 1.0f;
	CALL SUBOPT_0x4A
	CALL __SUBF12
	__PUTD1S 24
; 0000 026C 
; 0000 026D             if (end_x >= box_left && end_x <= box_right &&
; 0000 026E                 end_y >= box_bottom && end_y <= box_top) {
	__GETD1S 36
	CALL SUBOPT_0x4C
	BRLO _0xA6
	__GETD1S 32
	CALL SUBOPT_0x4C
	BREQ PC+3
	BRCS PC+2
	RJMP _0xA6
	__GETD1S 28
	CALL SUBOPT_0x4D
	BRLO _0xA6
	__GETD1S 24
	CALL SUBOPT_0x4D
	BREQ PC+3
	BRCS PC+2
	RJMP _0xA6
	RJMP _0xA7
_0xA6:
	RJMP _0xA5
_0xA7:
; 0000 026F                 ball_x = end_x;
	CALL SUBOPT_0x4E
; 0000 0270                 ball_y = end_y;
; 0000 0271                 flight_result = COLLISION_HIT;
; 0000 0272                 return;
	RJMP _0x20C000D
; 0000 0273             }
; 0000 0274         } else {
_0xA5:
	RJMP _0xA8
_0x90:
; 0000 0275             // Map 3: Chi tinh TRUNG khi dan nam gon ben trong long vong tron
; 0000 0276             target_cx = (float)((long)current_map.basket_x + (current_map.basket_w / 2));
	__GETW1MN _current_map,9
	CALL __CWD1
	PUSH R23
	PUSH R22
	PUSH R31
	PUSH R30
	CALL SUBOPT_0x4F
	POP  R26
	POP  R27
	POP  R24
	POP  R25
	CALL SUBOPT_0xC
	CALL __CDF1
	__PUTD1S 20
; 0000 0277             target_cy = (long)previous_target_y + (current_map.basket_h / 2)
; 0000 0278                       + ((long)target_y - previous_target_y) * (tick_fraction + remaining);
	CALL SUBOPT_0x50
	PUSH R23
	PUSH R22
	PUSH R31
	PUSH R30
	__GETW2MN _current_map,13
	CALL SUBOPT_0x51
	POP  R26
	POP  R27
	POP  R24
	POP  R25
	CALL SUBOPT_0xC
	PUSH R23
	PUSH R22
	PUSH R31
	PUSH R30
	CALL SUBOPT_0x1D
	CALL __CWD2
	CALL SUBOPT_0x50
	CALL __SWAPD12
	CALL __SUBD12
	PUSH R23
	PUSH R22
	PUSH R31
	PUSH R30
	CALL SUBOPT_0x24
	CALL SUBOPT_0x52
	POP  R26
	POP  R27
	POP  R24
	POP  R25
	CALL __CDF2
	CALL __MULF12
	POP  R26
	POP  R27
	POP  R24
	POP  R25
	CALL __CDF2
	CALL __ADDF12
	__PUTD1S 16
; 0000 0279             hit_r  = (float)(current_map.basket_w / 2) - 1.5f;
	CALL SUBOPT_0x4F
	CALL SUBOPT_0xF
	MOVW R26,R30
	MOVW R24,R22
	__GETD1N 0x3FC00000
	CALL SUBOPT_0x20
	__PUTD1S 12
; 0000 027A             dist_x = end_x - target_cx;
	__GETD2S 20
	CALL SUBOPT_0x29
	CALL __SUBF12
	__PUTD1S 8
; 0000 027B             dist_y = end_y - target_cy;
	__GETD2S 16
	CALL SUBOPT_0x2B
	CALL __SUBF12
	__PUTD1S 4
; 0000 027C 
; 0000 027D             if ((dist_x * dist_x + dist_y * dist_y) <= (hit_r * hit_r)) {
	__GETD1S 8
	CALL SUBOPT_0x1A
	PUSH R23
	PUSH R22
	PUSH R31
	PUSH R30
	CALL SUBOPT_0x13
	__GETD2S 4
	CALL __MULF12
	POP  R26
	POP  R27
	POP  R24
	POP  R25
	CALL __ADDF12
	PUSH R23
	PUSH R22
	PUSH R31
	PUSH R30
	__GETD1S 12
	CALL SUBOPT_0x11
	CALL __MULF12
	POP  R26
	POP  R27
	POP  R24
	POP  R25
	CALL __CMPF12
	BREQ PC+3
	BRCS PC+2
	RJMP _0xA9
; 0000 027E                 ball_x = end_x;
	CALL SUBOPT_0x4E
; 0000 027F                 ball_y = end_y;
; 0000 0280                 flight_result = COLLISION_HIT;
; 0000 0281                 return;
	RJMP _0x20C000D
; 0000 0282             }
; 0000 0283         }
_0xA9:
_0xA8:
; 0000 0284 
; 0000 0285         if (kind == COLLISION_NONE) {
	CPI  R17,0
	BRNE _0xAA
; 0000 0286             ball_x = end_x;
	CALL SUBOPT_0x29
	CALL SUBOPT_0x16
; 0000 0287             ball_y = end_y;
	CALL SUBOPT_0x2B
	CALL SUBOPT_0x19
; 0000 0288             vy -= GRAVITY * remaining;
	CALL SUBOPT_0x24
	CALL SUBOPT_0x53
	CALL SUBOPT_0x1C
; 0000 0289             return;
	RJMP _0x20C000D
; 0000 028A         }
; 0000 028B 
; 0000 028C         consumed = remaining * best;
_0xAA:
	CALL SUBOPT_0x54
	CALL SUBOPT_0x22
	CALL __MULF12
	__PUTD1SX 72
; 0000 028D         ball_x += dx * best;
	CALL SUBOPT_0x54
	CALL SUBOPT_0x2C
	CALL SUBOPT_0x25
	CALL SUBOPT_0x16
; 0000 028E         ball_y += dy * best;
	CALL SUBOPT_0x54
	CALL SUBOPT_0x33
	CALL SUBOPT_0x27
	CALL SUBOPT_0x19
; 0000 028F         vy -= GRAVITY * consumed;
	CALL SUBOPT_0x55
	CALL SUBOPT_0x53
	CALL SUBOPT_0x1C
; 0000 0290         tick_fraction += consumed;
	CALL SUBOPT_0x55
	CALL SUBOPT_0x52
	__PUTD1SX 108
; 0000 0291         remaining -= consumed;
	__GETD2SX 72
	CALL SUBOPT_0x24
	CALL __SUBF12
	CALL SUBOPT_0x21
; 0000 0292 
; 0000 0293         if (kind == COLLISION_HIT || kind == COLLISION_MISS) {
	CPI  R17,1
	BREQ _0xAC
	CPI  R17,2
	BRNE _0xAB
_0xAC:
; 0000 0294             flight_result = kind;
	STS  _flight_result_G000,R17
; 0000 0295             return;
	RJMP _0x20C000D
; 0000 0296         }
; 0000 0297 
; 0000 0298         if (normal_x != 0) {
_0xAB:
	CPI  R19,0
	BREQ _0xAE
; 0000 0299             vx = -vx * BOUNCE_FACTOR;
	LDS  R30,_vx
	LDS  R31,_vx+1
	LDS  R22,_vx+2
	LDS  R23,_vx+3
	CALL SUBOPT_0x56
	CALL SUBOPT_0x1B
; 0000 029A             ball_x += normal_x * COLLISION_SEPARATION_PX;
	MOV  R30,R19
	CALL SUBOPT_0x57
	CALL SUBOPT_0x25
	CALL SUBOPT_0x16
; 0000 029B         }
; 0000 029C         if (normal_y != 0) {
_0xAE:
	CPI  R18,0
	BREQ _0xAF
; 0000 029D             vy = -vy * BOUNCE_FACTOR;
	LDS  R30,_vy
	LDS  R31,_vy+1
	LDS  R22,_vy+2
	LDS  R23,_vy+3
	CALL SUBOPT_0x56
	CALL SUBOPT_0x1C
; 0000 029E             ball_y += normal_y * COLLISION_SEPARATION_PX;
	MOV  R30,R18
	CALL SUBOPT_0x57
	CALL SUBOPT_0x27
	CALL SUBOPT_0x19
; 0000 029F         }
; 0000 02A0 
; 0000 02A1         if (++contacts >= 4) {
_0xAF:
	SUBI R16,-LOW(1)
	CPI  R16,4
	BRLO _0xB0
; 0000 02A2             flight_result = COLLISION_MISS;
	LDI  R30,LOW(2)
	STS  _flight_result_G000,R30
; 0000 02A3             return;
	RJMP _0x20C000D
; 0000 02A4         }
; 0000 02A5     }
_0xB0:
	RJMP _0x76
_0x78:
; 0000 02A6 }
_0x20C000D:
	CALL __LOADLOCR4
	ADIW R28,63
	ADIW R28,53
	RET
; .FEND
;
;void physics_update_ball(void) {
; 0000 02A8 void physics_update_ball(void) {
_physics_update_ball:
; .FSTART _physics_update_ball
; 0000 02A9     unsigned char step;
; 0000 02AA     float duration;
; 0000 02AB 
; 0000 02AC     if (flight_result != COLLISION_NONE) return;
	SBIW R28,4
	ST   -Y,R17
;	step -> R17
;	duration -> Y+1
	LDS  R30,_flight_result_G000
	CPI  R30,0
	BRNE _0x20C000C
; 0000 02AD 
; 0000 02AE     duration = 1.0f / PHYSICS_SUBSTEPS_PER_TICK;
	__GETD1N 0x3E800000
	__PUTD1S 1
; 0000 02AF     for (step = 0;
	LDI  R17,LOW(0)
_0xB3:
; 0000 02B0          step < PHYSICS_SUBSTEPS_PER_TICK && flight_result == COLLISION_NONE;
	CPI  R17,4
	BRSH _0xB5
	LDS  R26,_flight_result_G000
	CPI  R26,LOW(0x0)
	BREQ _0xB6
_0xB5:
	RJMP _0xB4
_0xB6:
; 0000 02B1          ++step) {
; 0000 02B2         physics_advance_substep(duration, step * duration);
	CALL SUBOPT_0x58
	CALL __PUTPARD1
	MOV  R26,R17
	CLR  R27
	CALL SUBOPT_0x59
	CALL __CWD2
	CALL __CDF2
	CALL __MULF12
	MOVW R26,R30
	MOVW R24,R22
	RCALL _physics_advance_substep_G000
; 0000 02B3     }
	SUBI R17,-LOW(1)
	RJMP _0xB3
_0xB4:
; 0000 02B4 
; 0000 02B5     if (++flight_ticks >= PHYSICS_MAX_FLIGHT_TICKS &&
; 0000 02B6         flight_result == COLLISION_NONE) {
	LDI  R26,LOW(_flight_ticks_G000)
	LDI  R27,HIGH(_flight_ticks_G000)
	CALL SUBOPT_0x5A
	CPI  R30,LOW(0x1F4)
	LDI  R26,HIGH(0x1F4)
	CPC  R31,R26
	BRLO _0xB8
	LDS  R26,_flight_result_G000
	CPI  R26,LOW(0x0)
	BREQ _0xB9
_0xB8:
	RJMP _0xB7
_0xB9:
; 0000 02B7         flight_result = COLLISION_MISS;
	LDI  R30,LOW(2)
	STS  _flight_result_G000,R30
; 0000 02B8     }
; 0000 02B9 
; 0000 02BA     glcd_dirty = 1;
_0xB7:
	LDI  R30,LOW(1)
	MOV  R6,R30
; 0000 02BB }
_0x20C000C:
	LDD  R17,Y+0
	ADIW R28,5
	RET
; .FEND
;
;unsigned char physics_check_collision(void) {
; 0000 02BD unsigned char physics_check_collision(void) {
_physics_check_collision:
; .FSTART _physics_check_collision
; 0000 02BE     return flight_result;
	LDS  R30,_flight_result_G000
	RET
; 0000 02BF }
; .FEND
;
;
;// NHOM 4: DRIVER & DO HOA NOKIA 5110 TREN PORTG (84x48)
;#define DEG_TO_RAD 0.01745329f
;
;static unsigned char nokia_fb[504];
;
;static void nokia_write_byte(unsigned char dat, unsigned char is_data) {
; 0000 02C7 static void nokia_write_byte(unsigned char dat, unsigned char is_data) {
_nokia_write_byte_G000:
; .FSTART _nokia_write_byte_G000
; 0000 02C8     unsigned char i;
; 0000 02C9 
; 0000 02CA     if (is_data) PORTG |=  (1 << NOKIA_DC_BIT);
	ST   -Y,R26
	ST   -Y,R17
;	dat -> Y+2
;	is_data -> Y+1
;	i -> R17
	LDD  R30,Y+1
	CPI  R30,0
	BREQ _0xBA
	LDS  R30,101
	ORI  R30,1
	RJMP _0x19A
; 0000 02CB     else         PORTG &= ~(1 << NOKIA_DC_BIT);
_0xBA:
	LDS  R30,101
	ANDI R30,0xFE
_0x19A:
	STS  101,R30
; 0000 02CC 
; 0000 02CD     PORTG &= ~(1 << NOKIA_CE_BIT);
	LDS  R30,101
	ANDI R30,0xEF
	STS  101,R30
; 0000 02CE     for (i = 0; i < 8; i++) {
	LDI  R17,LOW(0)
_0xBD:
	CPI  R17,8
	BRSH _0xBE
; 0000 02CF         if (dat & 0x80) PORTG |=  (1 << NOKIA_DIN_BIT);
	LDD  R30,Y+2
	ANDI R30,LOW(0x80)
	BREQ _0xBF
	LDS  R30,101
	ORI  R30,2
	RJMP _0x19B
; 0000 02D0         else            PORTG &= ~(1 << NOKIA_DIN_BIT);
_0xBF:
	LDS  R30,101
	ANDI R30,0xFD
_0x19B:
	STS  101,R30
; 0000 02D1 
; 0000 02D2         PORTG |=  (1 << NOKIA_CLK_BIT);
	LDS  R30,101
	ORI  R30,4
	STS  101,R30
; 0000 02D3         dat <<= 1;
	LDD  R30,Y+2
	LSL  R30
	STD  Y+2,R30
; 0000 02D4         PORTG &= ~(1 << NOKIA_CLK_BIT);
	LDS  R30,101
	ANDI R30,0xFB
	STS  101,R30
; 0000 02D5     }
	SUBI R17,-1
	RJMP _0xBD
_0xBE:
; 0000 02D6     PORTG |= (1 << NOKIA_CE_BIT);
	LDS  R30,101
	ORI  R30,0x10
	STS  101,R30
; 0000 02D7 }
	LDD  R17,Y+0
	ADIW R28,3
	RET
; .FEND
;
;static void nokia_flush(void) {
; 0000 02D9 static void nokia_flush(void) {
_nokia_flush_G000:
; .FSTART _nokia_flush_G000
; 0000 02DA     unsigned int i;
; 0000 02DB 
; 0000 02DC     nokia_write_byte(0x80, 0);
	ST   -Y,R17
	ST   -Y,R16
;	i -> R16,R17
	LDI  R30,LOW(128)
	CALL SUBOPT_0x5B
; 0000 02DD     nokia_write_byte(0x40, 0);
	LDI  R30,LOW(64)
	CALL SUBOPT_0x5B
; 0000 02DE     for (i = 0; i < 504; i++) {
	__GETWRN 16,17,0
_0xC2:
	__CPWRN 16,17,504
	BRSH _0xC3
; 0000 02DF         nokia_write_byte(nokia_fb[i], 1);
	LDI  R26,LOW(_nokia_fb_G000)
	LDI  R27,HIGH(_nokia_fb_G000)
	ADD  R26,R16
	ADC  R27,R17
	LD   R30,X
	ST   -Y,R30
	LDI  R26,LOW(1)
	RCALL _nokia_write_byte_G000
; 0000 02E0     }
	__ADDWRN 16,17,1
	RJMP _0xC2
_0xC3:
; 0000 02E1 }
	RJMP _0x20C000B
; .FEND
;
;static void fb_clear(void) {
; 0000 02E3 static void fb_clear(void) {
_fb_clear_G000:
; .FSTART _fb_clear_G000
; 0000 02E4     unsigned int i;
; 0000 02E5     for (i = 0; i < 504; i++) nokia_fb[i] = 0x00;
	ST   -Y,R17
	ST   -Y,R16
;	i -> R16,R17
	__GETWRN 16,17,0
_0xC5:
	__CPWRN 16,17,504
	BRSH _0xC6
	LDI  R26,LOW(_nokia_fb_G000)
	LDI  R27,HIGH(_nokia_fb_G000)
	ADD  R26,R16
	ADC  R27,R17
	LDI  R30,LOW(0)
	ST   X,R30
	__ADDWRN 16,17,1
	RJMP _0xC5
_0xC6:
; 0000 02E6 }
_0x20C000B:
	LD   R16,Y+
	LD   R17,Y+
	RET
; .FEND
;
;static void fb_setpixel(int x, int y) {
; 0000 02E8 static void fb_setpixel(int x, int y) {
_fb_setpixel_G000:
; .FSTART _fb_setpixel_G000
; 0000 02E9     if (x < 0 || x >= SCREEN_W || y < 0 || y >= SCREEN_H) return;
	ST   -Y,R27
	ST   -Y,R26
;	x -> Y+2
;	y -> Y+0
	LDD  R26,Y+3
	TST  R26
	BRMI _0xC8
	LDD  R26,Y+2
	LDD  R27,Y+2+1
	CPI  R26,LOW(0x54)
	LDI  R30,HIGH(0x54)
	CPC  R27,R30
	BRGE _0xC8
	LDD  R26,Y+1
	TST  R26
	BRMI _0xC8
	LD   R26,Y
	LDD  R27,Y+1
	SBIW R26,48
	BRLT _0xC7
_0xC8:
	RJMP _0x20C000A
; 0000 02EA     nokia_fb[(y >> 3) * SCREEN_W + x] |= (1 << (y & 7));
_0xC7:
	LD   R30,Y
	LDD  R31,Y+1
	CALL __ASRW3
	LDI  R26,LOW(84)
	LDI  R27,HIGH(84)
	CALL __MULW12
	LDD  R26,Y+2
	LDD  R27,Y+2+1
	ADD  R30,R26
	ADC  R31,R27
	SUBI R30,LOW(-_nokia_fb_G000)
	SBCI R31,HIGH(-_nokia_fb_G000)
	MOVW R22,R30
	LD   R1,Z
	LD   R30,Y
	ANDI R30,LOW(0x7)
	LDI  R26,LOW(1)
	CALL __LSLB12
	OR   R30,R1
	MOVW R26,R22
	ST   X,R30
; 0000 02EB }
	RJMP _0x20C000A
; .FEND
;
;static void fb_line(int x0, int y0, int x1, int y1) {
; 0000 02ED static void fb_line(int x0, int y0, int x1, int y1) {
_fb_line_G000:
; .FSTART _fb_line_G000
; 0000 02EE     int dx, sx, dy, sy, err, e2;
; 0000 02EF 
; 0000 02F0     dx  = (x1 > x0) ? (x1 - x0) : (x0 - x1);
	ST   -Y,R27
	ST   -Y,R26
	SBIW R28,6
	CALL __SAVELOCR6
;	x0 -> Y+18
;	y0 -> Y+16
;	x1 -> Y+14
;	y1 -> Y+12
;	dx -> R16,R17
;	sx -> R18,R19
;	dy -> R20,R21
;	sy -> Y+10
;	err -> Y+8
;	e2 -> Y+6
	LDD  R30,Y+18
	LDD  R31,Y+18+1
	LDD  R26,Y+14
	LDD  R27,Y+14+1
	CP   R30,R26
	CPC  R31,R27
	BRGE _0xCA
	LDD  R26,Y+18
	LDD  R27,Y+18+1
	LDD  R30,Y+14
	LDD  R31,Y+14+1
	RJMP _0x19C
_0xCA:
	LDD  R26,Y+14
	LDD  R27,Y+14+1
	LDD  R30,Y+18
	LDD  R31,Y+18+1
_0x19C:
	SUB  R30,R26
	SBC  R31,R27
	MOVW R16,R30
; 0000 02F1     sx  = (x0 < x1) ? 1 : -1;
	LDD  R30,Y+14
	LDD  R31,Y+14+1
	LDD  R26,Y+18
	LDD  R27,Y+18+1
	CP   R26,R30
	CPC  R27,R31
	BRGE _0xCD
	LDI  R30,LOW(1)
	LDI  R31,HIGH(1)
	RJMP _0xCE
_0xCD:
	LDI  R30,LOW(65535)
	LDI  R31,HIGH(65535)
_0xCE:
	MOVW R18,R30
; 0000 02F2     dy  = (y1 > y0) ? (y0 - y1) : (y1 - y0);
	LDD  R30,Y+16
	LDD  R31,Y+16+1
	LDD  R26,Y+12
	LDD  R27,Y+12+1
	CP   R30,R26
	CPC  R31,R27
	BRGE _0xD0
	RJMP _0x19D
_0xD0:
	LDD  R26,Y+16
	LDD  R27,Y+16+1
	LDD  R30,Y+12
	LDD  R31,Y+12+1
_0x19D:
	SUB  R30,R26
	SBC  R31,R27
	MOVW R20,R30
; 0000 02F3     sy  = (y0 < y1) ? 1 : -1;
	LDD  R30,Y+12
	LDD  R31,Y+12+1
	LDD  R26,Y+16
	LDD  R27,Y+16+1
	CP   R26,R30
	CPC  R27,R31
	BRGE _0xD3
	LDI  R30,LOW(1)
	LDI  R31,HIGH(1)
	RJMP _0xD4
_0xD3:
	LDI  R30,LOW(65535)
	LDI  R31,HIGH(65535)
_0xD4:
	STD  Y+10,R30
	STD  Y+10+1,R31
; 0000 02F4     err = dx + dy;
	MOVW R30,R20
	ADD  R30,R16
	ADC  R31,R17
	STD  Y+8,R30
	STD  Y+8+1,R31
; 0000 02F5 
; 0000 02F6     while (1) {
_0xD6:
; 0000 02F7         fb_setpixel(x0, y0);
	LDD  R30,Y+18
	LDD  R31,Y+18+1
	ST   -Y,R31
	ST   -Y,R30
	LDD  R26,Y+18
	LDD  R27,Y+18+1
	RCALL _fb_setpixel_G000
; 0000 02F8         if (x0 == x1 && y0 == y1) break;
	LDD  R30,Y+14
	LDD  R31,Y+14+1
	LDD  R26,Y+18
	LDD  R27,Y+18+1
	CP   R30,R26
	CPC  R31,R27
	BRNE _0xDA
	LDD  R30,Y+12
	LDD  R31,Y+12+1
	LDD  R26,Y+16
	LDD  R27,Y+16+1
	CP   R30,R26
	CPC  R31,R27
	BREQ _0xDB
_0xDA:
	RJMP _0xD9
_0xDB:
	RJMP _0xD8
; 0000 02F9         e2 = 2 * err;
_0xD9:
	LDD  R30,Y+8
	LDD  R31,Y+8+1
	LSL  R30
	ROL  R31
	CALL SUBOPT_0x5C
; 0000 02FA         if (e2 >= dy) { err += dy; x0 += sx; }
	CP   R26,R20
	CPC  R27,R21
	BRLT _0xDC
	MOVW R30,R20
	CALL SUBOPT_0x5D
	MOVW R30,R18
	LDD  R26,Y+18
	LDD  R27,Y+18+1
	ADD  R30,R26
	ADC  R31,R27
	STD  Y+18,R30
	STD  Y+18+1,R31
; 0000 02FB         if (e2 <= dx) { err += dx; y0 += sy; }
_0xDC:
	LDD  R26,Y+6
	LDD  R27,Y+6+1
	CP   R16,R26
	CPC  R17,R27
	BRLT _0xDD
	MOVW R30,R16
	CALL SUBOPT_0x5D
	LDD  R30,Y+10
	LDD  R31,Y+10+1
	LDD  R26,Y+16
	LDD  R27,Y+16+1
	ADD  R30,R26
	ADC  R31,R27
	STD  Y+16,R30
	STD  Y+16+1,R31
; 0000 02FC     }
_0xDD:
	RJMP _0xD6
_0xD8:
; 0000 02FD }
	CALL __LOADLOCR6
	ADIW R28,20
	RET
; .FEND
;
;static void fb_bar(int x0, int y0, int x1, int y1) {
; 0000 02FF static void fb_bar(int x0, int y0, int x1, int y1) {
_fb_bar_G000:
; .FSTART _fb_bar_G000
; 0000 0300     int x, y;
; 0000 0301 
; 0000 0302     if (x0 > x1) { x = x0; x0 = x1; x1 = x; }
	ST   -Y,R27
	ST   -Y,R26
	CALL __SAVELOCR4
;	x0 -> Y+10
;	y0 -> Y+8
;	x1 -> Y+6
;	y1 -> Y+4
;	x -> R16,R17
;	y -> R18,R19
	LDD  R30,Y+6
	LDD  R31,Y+6+1
	LDD  R26,Y+10
	LDD  R27,Y+10+1
	CP   R30,R26
	CPC  R31,R27
	BRGE _0xDE
	__GETWRS 16,17,10
	STD  Y+10,R30
	STD  Y+10+1,R31
	__PUTWSR 16,17,6
; 0000 0303     if (y0 > y1) { y = y0; y0 = y1; y1 = y; }
_0xDE:
	LDD  R30,Y+4
	LDD  R31,Y+4+1
	LDD  R26,Y+8
	LDD  R27,Y+8+1
	CP   R30,R26
	CPC  R31,R27
	BRGE _0xDF
	__GETWRS 18,19,8
	STD  Y+8,R30
	STD  Y+8+1,R31
	__PUTWSR 18,19,4
; 0000 0304     for (y = y0; y <= y1; y++) {
_0xDF:
	__GETWRS 18,19,8
_0xE1:
	LDD  R30,Y+4
	LDD  R31,Y+4+1
	CP   R30,R18
	CPC  R31,R19
	BRLT _0xE2
; 0000 0305         for (x = x0; x <= x1; x++) fb_setpixel(x, y);
	__GETWRS 16,17,10
_0xE4:
	LDD  R30,Y+6
	LDD  R31,Y+6+1
	CP   R30,R16
	CPC  R31,R17
	BRLT _0xE5
	ST   -Y,R17
	ST   -Y,R16
	MOVW R26,R18
	RCALL _fb_setpixel_G000
	__ADDWRN 16,17,1
	RJMP _0xE4
_0xE5:
; 0000 0306 }
	__ADDWRN 18,19,1
	RJMP _0xE1
_0xE2:
; 0000 0307 }
	CALL __LOADLOCR4
	RJMP _0x20C0009
; .FEND
;
;static void fb_circle(int cx, int cy, int r) {
; 0000 0309 static void fb_circle(int cx, int cy, int r) {
_fb_circle_G000:
; .FSTART _fb_circle_G000
; 0000 030A     int x, y, err;
; 0000 030B 
; 0000 030C     x = r;
	ST   -Y,R27
	ST   -Y,R26
	CALL __SAVELOCR6
;	cx -> Y+10
;	cy -> Y+8
;	r -> Y+6
;	x -> R16,R17
;	y -> R18,R19
;	err -> R20,R21
	__GETWRS 16,17,6
; 0000 030D     y = 0;
	__GETWRN 18,19,0
; 0000 030E     err = 1 - x;
	LDI  R30,LOW(1)
	LDI  R31,HIGH(1)
	SUB  R30,R16
	SBC  R31,R17
	MOVW R20,R30
; 0000 030F     while (x >= y) {
_0xE6:
	__CPWRR 16,17,18,19
	BRGE PC+2
	RJMP _0xE8
; 0000 0310         fb_setpixel(cx + x, cy + y); fb_setpixel(cx + y, cy + x);
	CALL SUBOPT_0x5E
	CALL SUBOPT_0x5F
	CALL SUBOPT_0x60
	CALL SUBOPT_0x61
; 0000 0311         fb_setpixel(cx - y, cy + x); fb_setpixel(cx - x, cy + y);
	SUB  R30,R18
	SBC  R31,R19
	ST   -Y,R31
	ST   -Y,R30
	CALL SUBOPT_0x61
	SUB  R30,R16
	SBC  R31,R17
	ST   -Y,R31
	ST   -Y,R30
	CALL SUBOPT_0x5F
; 0000 0312         fb_setpixel(cx - x, cy - y); fb_setpixel(cx - y, cy - x);
	LDD  R30,Y+10
	LDD  R31,Y+10+1
	SUB  R30,R16
	SBC  R31,R17
	CALL SUBOPT_0x62
	SUB  R26,R18
	SBC  R27,R19
	RCALL _fb_setpixel_G000
	LDD  R30,Y+10
	LDD  R31,Y+10+1
	SUB  R30,R18
	SBC  R31,R19
	CALL SUBOPT_0x62
	SUB  R26,R16
	SBC  R27,R17
	RCALL _fb_setpixel_G000
; 0000 0313         fb_setpixel(cx + y, cy - x); fb_setpixel(cx + x, cy - y);
	CALL SUBOPT_0x60
	LDD  R26,Y+10
	LDD  R27,Y+10+1
	SUB  R26,R16
	SBC  R27,R17
	RCALL _fb_setpixel_G000
	CALL SUBOPT_0x5E
	LDD  R26,Y+10
	LDD  R27,Y+10+1
	SUB  R26,R18
	SBC  R27,R19
	RCALL _fb_setpixel_G000
; 0000 0314         y++;
	__ADDWRN 18,19,1
; 0000 0315         if (err < 0) err += 2 * y + 1;
	TST  R21
	BRPL _0xE9
	MOVW R30,R18
	RJMP _0x19E
; 0000 0316         else { x--; err += 2 * (y - x) + 1; }
_0xE9:
	__SUBWRN 16,17,1
	MOVW R30,R18
	SUB  R30,R16
	SBC  R31,R17
_0x19E:
	LSL  R30
	ROL  R31
	ADIW R30,1
	__ADDWRR 20,21,30,31
; 0000 0317     }
	RJMP _0xE6
_0xE8:
; 0000 0318 }
	RJMP _0x20C0008
; .FEND
;
;static void fb_fillcircle(int cx, int cy, int r) {
; 0000 031A static void fb_fillcircle(int cx, int cy, int r) {
_fb_fillcircle_G000:
; .FSTART _fb_fillcircle_G000
; 0000 031B     int x, y;
; 0000 031C 
; 0000 031D     for (y = -r; y <= r; y++) {
	ST   -Y,R27
	ST   -Y,R26
	CALL __SAVELOCR4
;	cx -> Y+8
;	cy -> Y+6
;	r -> Y+4
;	x -> R16,R17
;	y -> R18,R19
	LDD  R30,Y+4
	LDD  R31,Y+4+1
	CALL __ANEGW1
	MOVW R18,R30
_0xEC:
	LDD  R30,Y+4
	LDD  R31,Y+4+1
	CP   R30,R18
	CPC  R31,R19
	BRLT _0xED
; 0000 031E         for (x = -r; x <= r; x++) {
	CALL __ANEGW1
	MOVW R16,R30
_0xEF:
	LDD  R30,Y+4
	LDD  R31,Y+4+1
	CP   R30,R16
	CPC  R31,R17
	BRLT _0xF0
; 0000 031F             if (x * x + y * y <= r * r) fb_setpixel(cx + x, cy + y);
	MOVW R30,R16
	MOVW R26,R16
	CALL __MULW12
	MOVW R22,R30
	MOVW R30,R18
	MOVW R26,R18
	CALL __MULW12
	__ADDWRR 22,23,30,31
	LDD  R30,Y+4
	LDD  R31,Y+4+1
	LDD  R26,Y+4
	LDD  R27,Y+4+1
	CALL __MULW12
	CP   R30,R22
	CPC  R31,R23
	BRLT _0xF1
	MOVW R30,R16
	LDD  R26,Y+8
	LDD  R27,Y+8+1
	ADD  R30,R26
	ADC  R31,R27
	ST   -Y,R31
	ST   -Y,R30
	MOVW R30,R18
	LDD  R26,Y+8
	LDD  R27,Y+8+1
	ADD  R26,R30
	ADC  R27,R31
	RCALL _fb_setpixel_G000
; 0000 0320         }
_0xF1:
	__ADDWRN 16,17,1
	RJMP _0xEF
_0xF0:
; 0000 0321     }
	__ADDWRN 18,19,1
	RJMP _0xEC
_0xED:
; 0000 0322 }
	CALL __LOADLOCR4
	ADIW R28,10
	RET
; .FEND
;
;static int phys_to_glcd_y(int py) {
; 0000 0324 static int phys_to_glcd_y(int py) {
_phys_to_glcd_y_G000:
; .FSTART _phys_to_glcd_y_G000
; 0000 0325     int gy = (SCREEN_H - 1) - py;
; 0000 0326     if (gy < 0) gy = 0;
	CALL SUBOPT_0x63
;	py -> Y+2
;	gy -> R16,R17
	LDI  R30,LOW(47)
	LDI  R31,HIGH(47)
	SUB  R30,R26
	SBC  R31,R27
	MOVW R16,R30
	TST  R17
	BRPL _0xF2
	__GETWRN 16,17,0
; 0000 0327     if (gy >= SCREEN_H) gy = SCREEN_H - 1;
_0xF2:
	__CPWRN 16,17,48
	BRLT _0xF3
	__GETWRN 16,17,47
; 0000 0328     return gy;
_0xF3:
	MOVW R30,R16
	LDD  R17,Y+1
	LDD  R16,Y+0
_0x20C000A:
	ADIW R28,4
	RET
; 0000 0329 }
; .FEND
;
;static int clamp_glcd_x(int gx) {
; 0000 032B static int clamp_glcd_x(int gx) {
_clamp_glcd_x_G000:
; .FSTART _clamp_glcd_x_G000
; 0000 032C     if (gx < 0) return 0;
	ST   -Y,R27
	ST   -Y,R26
;	gx -> Y+0
	LDD  R26,Y+1
	TST  R26
	BRPL _0xF4
	LDI  R30,LOW(0)
	LDI  R31,HIGH(0)
	JMP  _0x20C0006
; 0000 032D     if (gx >= SCREEN_W) return SCREEN_W - 1;
_0xF4:
	LD   R26,Y
	LDD  R27,Y+1
	CPI  R26,LOW(0x54)
	LDI  R30,HIGH(0x54)
	CPC  R27,R30
	BRLT _0xF5
	LDI  R30,LOW(83)
	LDI  R31,HIGH(83)
	JMP  _0x20C0006
; 0000 032E     return gx;
_0xF5:
	LD   R30,Y
	LDD  R31,Y+1
	JMP  _0x20C0006
; 0000 032F }
; .FEND
;
;void glcd_ui_init(void) {
; 0000 0331 void glcd_ui_init(void) {
_glcd_ui_init:
; .FSTART _glcd_ui_init
; 0000 0332     DDRG  |= (1 << NOKIA_DC_BIT) | (1 << NOKIA_DIN_BIT) | (1 << NOKIA_CLK_BIT)
; 0000 0333            | (1 << NOKIA_RST_BIT) | (1 << NOKIA_CE_BIT);
	LDS  R30,100
	ORI  R30,LOW(0x1F)
	STS  100,R30
; 0000 0334     PORTG |= (1 << NOKIA_RST_BIT) | (1 << NOKIA_CE_BIT);
	LDS  R30,101
	ORI  R30,LOW(0x18)
	STS  101,R30
; 0000 0335     PORTG &= ~(1 << NOKIA_CLK_BIT);
	LDS  R30,101
	ANDI R30,0xFB
	STS  101,R30
; 0000 0336 
; 0000 0337     LCD_BL = 1;
	SBI  0x12,7
; 0000 0338 
; 0000 0339     PORTG &= ~(1 << NOKIA_RST_BIT);
	LDS  R30,101
	ANDI R30,0XF7
	STS  101,R30
; 0000 033A     delay_ms(10);
	LDI  R26,LOW(10)
	LDI  R27,0
	CALL _delay_ms
; 0000 033B     PORTG |=  (1 << NOKIA_RST_BIT);
	LDS  R30,101
	ORI  R30,8
	STS  101,R30
; 0000 033C 
; 0000 033D     nokia_write_byte(0x21, 0);
	LDI  R30,LOW(33)
	CALL SUBOPT_0x5B
; 0000 033E     nokia_write_byte(0xC2, 0);
	LDI  R30,LOW(194)
	CALL SUBOPT_0x5B
; 0000 033F     nokia_write_byte(0x04, 0);
	LDI  R30,LOW(4)
	CALL SUBOPT_0x5B
; 0000 0340     nokia_write_byte(0x14, 0);
	LDI  R30,LOW(20)
	CALL SUBOPT_0x5B
; 0000 0341     nokia_write_byte(0x20, 0);
	LDI  R30,LOW(32)
	CALL SUBOPT_0x5B
; 0000 0342     nokia_write_byte(0x0C, 0);
	LDI  R30,LOW(12)
	CALL SUBOPT_0x5B
; 0000 0343 
; 0000 0344     fb_clear();
	RCALL _fb_clear_G000
; 0000 0345     nokia_flush();
	RCALL _nokia_flush_G000
; 0000 0346     glcd_dirty = 1;
	LDI  R30,LOW(1)
	MOV  R6,R30
; 0000 0347 }
	RET
; .FEND
;
;static void glcd_draw_cannon(void) {
; 0000 0349 static void glcd_draw_cannon(void) {
_glcd_draw_cannon_G000:
; .FSTART _glcd_draw_cannon_G000
; 0000 034A     float rad;
; 0000 034B     int base_gx, base_gy, tip_gx, tip_gy, dot_x, dot_y;
; 0000 034C 
; 0000 034D     rad     = (float)angle * DEG_TO_RAD;
	SBIW R28,10
	CALL __SAVELOCR6
;	rad -> Y+12
;	base_gx -> R16,R17
;	base_gy -> R18,R19
;	tip_gx -> R20,R21
;	tip_gy -> Y+10
;	dot_x -> Y+8
;	dot_y -> Y+6
	MOVW R30,R12
	CALL SUBOPT_0xF
	__GETD2N 0x3C8EFA34
	CALL SUBOPT_0x10
; 0000 034E     base_gx = CANNON_X;
	__GETWRN 16,17,6
; 0000 034F     base_gy = phys_to_glcd_y(CANNON_Y);
	LDI  R26,LOW(5)
	LDI  R27,0
	RCALL _phys_to_glcd_y_G000
	MOVW R18,R30
; 0000 0350     tip_gx  = clamp_glcd_x((int)(CANNON_X + BARREL_LEN * cos(rad) + 0.5f));
	CALL SUBOPT_0x64
	CALL SUBOPT_0x14
	CALL SUBOPT_0x15
	CALL SUBOPT_0x65
	RCALL _clamp_glcd_x_G000
	MOVW R20,R30
; 0000 0351     tip_gy  = phys_to_glcd_y((int)(CANNON_Y + BARREL_LEN * sin(rad) + 0.5f));
	CALL SUBOPT_0x12
	CALL SUBOPT_0x14
	CALL SUBOPT_0x18
	CALL SUBOPT_0x65
	RCALL _phys_to_glcd_y_G000
	STD  Y+10,R30
	STD  Y+10+1,R31
; 0000 0352 
; 0000 0353     fb_fillcircle(base_gx, base_gy, 4);
	ST   -Y,R17
	ST   -Y,R16
	ST   -Y,R19
	ST   -Y,R18
	LDI  R26,LOW(4)
	LDI  R27,0
	RCALL _fb_fillcircle_G000
; 0000 0354     fb_bar(1, base_gy + 1, 11, SCREEN_H - 1);
	LDI  R30,LOW(1)
	LDI  R31,HIGH(1)
	ST   -Y,R31
	ST   -Y,R30
	MOVW R30,R18
	ADIW R30,1
	ST   -Y,R31
	ST   -Y,R30
	LDI  R30,LOW(11)
	LDI  R31,HIGH(11)
	ST   -Y,R31
	ST   -Y,R30
	LDI  R26,LOW(47)
	LDI  R27,0
	RCALL _fb_bar_G000
; 0000 0355 
; 0000 0356     fb_line(base_gx, base_gy, tip_gx, tip_gy);
	ST   -Y,R17
	ST   -Y,R16
	ST   -Y,R19
	ST   -Y,R18
	ST   -Y,R21
	ST   -Y,R20
	LDD  R26,Y+16
	LDD  R27,Y+16+1
	RCALL _fb_line_G000
; 0000 0357     if (base_gy > 0 && tip_gy > 0) {
	CLR  R0
	CP   R0,R18
	CPC  R0,R19
	BRGE _0xF9
	LDD  R26,Y+10
	LDD  R27,Y+10+1
	CALL __CPW02
	BRLT _0xFA
_0xF9:
	RJMP _0xF8
_0xFA:
; 0000 0358         fb_line(base_gx, base_gy - 1, tip_gx, tip_gy - 1);
	ST   -Y,R17
	ST   -Y,R16
	MOVW R30,R18
	SBIW R30,1
	ST   -Y,R31
	ST   -Y,R30
	ST   -Y,R21
	ST   -Y,R20
	LDD  R26,Y+16
	LDD  R27,Y+16+1
	SBIW R26,1
	RCALL _fb_line_G000
; 0000 0359     }
; 0000 035A 
; 0000 035B     if (game_state == ST_AIM) {
_0xF8:
	TST  R9
	BRNE _0xFB
; 0000 035C         dot_x = (int)(CANNON_X + (BARREL_LEN + 4) * cos(rad) + 0.5f);
	CALL SUBOPT_0x64
	CALL SUBOPT_0x66
	CALL SUBOPT_0x15
	CALL SUBOPT_0x67
	STD  Y+8,R30
	STD  Y+8+1,R31
; 0000 035D         dot_y = (SCREEN_H - 1) - (int)(CANNON_Y + (BARREL_LEN + 4) * sin(rad) + 0.5f);
	CALL SUBOPT_0x12
	CALL SUBOPT_0x66
	CALL SUBOPT_0x18
	CALL SUBOPT_0x67
	CALL SUBOPT_0x68
; 0000 035E         fb_setpixel(dot_x, dot_y);
; 0000 035F 
; 0000 0360         dot_x = (int)(CANNON_X + (BARREL_LEN + 8) * cos(rad) + 0.5f);
	CALL SUBOPT_0x64
	CALL SUBOPT_0x69
	CALL SUBOPT_0x15
	CALL SUBOPT_0x67
	STD  Y+8,R30
	STD  Y+8+1,R31
; 0000 0361         dot_y = (SCREEN_H - 1) - (int)(CANNON_Y + (BARREL_LEN + 8) * sin(rad) + 0.5f);
	CALL SUBOPT_0x12
	CALL SUBOPT_0x69
	CALL SUBOPT_0x18
	CALL SUBOPT_0x67
	CALL SUBOPT_0x68
; 0000 0362         fb_setpixel(dot_x, dot_y);
; 0000 0363     }
; 0000 0364 }
_0xFB:
	CALL __LOADLOCR6
	ADIW R28,16
	RET
; .FEND
;
;static void glcd_draw_wall(unsigned char idx) {
; 0000 0366 static void glcd_draw_wall(unsigned char idx) {
_glcd_draw_wall_G000:
; .FSTART _glcd_draw_wall_G000
; 0000 0367     int wx0, wx1, wy0, wy1;
; 0000 0368 
; 0000 0369     if (!MAPS[idx].has_wall) return;
	ST   -Y,R26
	SBIW R28,2
	CALL __SAVELOCR6
;	idx -> Y+8
;	wx0 -> R16,R17
;	wx1 -> R18,R19
;	wy0 -> R20,R21
;	wy1 -> Y+6
	CALL SUBOPT_0x6A
	LPM  R30,Z
	CPI  R30,0
	BRNE _0xFC
	CALL __LOADLOCR6
	JMP  _0x20C0003
; 0000 036A 
; 0000 036B     wx0 = clamp_glcd_x(MAPS[idx].wall_x);
_0xFC:
	CALL SUBOPT_0x6A
	ADIW R30,1
	CALL __GETW2PF
	RCALL _clamp_glcd_x_G000
	MOVW R16,R30
; 0000 036C     wx1 = clamp_glcd_x(MAPS[idx].wall_x + MAPS[idx].wall_w - 1);
	CALL SUBOPT_0x6A
	MOVW R26,R30
	ADIW R30,1
	CALL SUBOPT_0x6B
	ADIW R30,5
	CALL SUBOPT_0x6C
	RCALL _clamp_glcd_x_G000
	MOVW R18,R30
; 0000 036D     wy1 = phys_to_glcd_y(MAPS[idx].wall_y);
	CALL SUBOPT_0x6A
	ADIW R30,3
	CALL __GETW2PF
	RCALL _phys_to_glcd_y_G000
	STD  Y+6,R30
	STD  Y+6+1,R31
; 0000 036E     wy0 = phys_to_glcd_y(MAPS[idx].wall_y + MAPS[idx].wall_h - 1);
	CALL SUBOPT_0x6A
	MOVW R26,R30
	ADIW R30,3
	CALL SUBOPT_0x6B
	ADIW R30,7
	CALL SUBOPT_0x6C
	CALL SUBOPT_0x6D
; 0000 036F 
; 0000 0370     fb_bar(wx0, wy0, wx1, wy1);
	ST   -Y,R19
	ST   -Y,R18
	LDD  R26,Y+12
	LDD  R27,Y+12+1
	RCALL _fb_bar_G000
; 0000 0371 }
	CALL __LOADLOCR6
	JMP  _0x20C0003
; .FEND
;
;static void glcd_draw_target(unsigned char idx) {
; 0000 0373 static void glcd_draw_target(unsigned char idx) {
_glcd_draw_target_G000:
; .FSTART _glcd_draw_target_G000
; 0000 0374     int bx0, bx1, by_top, by_bot;
; 0000 0375     int cx, cy, r;
; 0000 0376 
; 0000 0377     if (!MAPS[idx].is_moving) {
	ST   -Y,R26
	SBIW R28,8
	CALL __SAVELOCR6
;	idx -> Y+14
;	bx0 -> R16,R17
;	bx1 -> R18,R19
;	by_top -> R20,R21
;	by_bot -> Y+12
;	cx -> Y+10
;	cy -> Y+8
;	r -> Y+6
	CALL SUBOPT_0x6E
	ADIW R30,19
	LPM  R30,Z
	CPI  R30,0
	BRNE _0xFD
; 0000 0378         // Map 1 & Map 2: 1 khung chu nhat ho mieng huong len (hinh chu U)
; 0000 0379         bx0    = clamp_glcd_x(MAPS[idx].basket_x);
	CALL SUBOPT_0x6E
	ADIW R30,9
	CALL __GETW2PF
	RCALL _clamp_glcd_x_G000
	MOVW R16,R30
; 0000 037A         bx1    = clamp_glcd_x(MAPS[idx].basket_x + MAPS[idx].basket_w - 1);
	CALL SUBOPT_0x6E
	MOVW R26,R30
	ADIW R30,9
	CALL SUBOPT_0x6B
	ADIW R30,11
	CALL SUBOPT_0x6C
	RCALL _clamp_glcd_x_G000
	MOVW R18,R30
; 0000 037B         by_bot = phys_to_glcd_y(target_y);
	CALL SUBOPT_0x1D
	RCALL _phys_to_glcd_y_G000
	STD  Y+12,R30
	STD  Y+12+1,R31
; 0000 037C         by_top = phys_to_glcd_y(target_y + MAPS[idx].basket_h);
	CALL SUBOPT_0x6E
	ADIW R30,13
	CALL __GETW1PF
	CALL SUBOPT_0x1D
	ADD  R26,R30
	ADC  R27,R31
	CALL SUBOPT_0x6D
; 0000 037D 
; 0000 037E         fb_line(bx0, by_top, bx0, by_bot); // Thanh ben trai
	ST   -Y,R17
	ST   -Y,R16
	CALL SUBOPT_0x6F
; 0000 037F         fb_line(bx0, by_bot, bx1, by_bot); // Day khung chu nhat
	ST   -Y,R17
	ST   -Y,R16
	LDD  R30,Y+14
	LDD  R31,Y+14+1
	ST   -Y,R31
	ST   -Y,R30
	ST   -Y,R19
	ST   -Y,R18
	CALL SUBOPT_0x6F
; 0000 0380         fb_line(bx1, by_top, bx1, by_bot); // Thanh ben phai
	ST   -Y,R19
	ST   -Y,R18
	ST   -Y,R21
	ST   -Y,R20
	ST   -Y,R19
	ST   -Y,R18
	CALL SUBOPT_0x6F
; 0000 0381     } else {
	RJMP _0xFE
_0xFD:
; 0000 0382         // Map 3: Vong tron rong ruot di chuyen len xuong
; 0000 0383         r = MAPS[idx].basket_w / 2;
	CALL SUBOPT_0x6E
	ADIW R30,11
	CALL __GETW2PF
	CALL SUBOPT_0x51
	CALL SUBOPT_0x5C
; 0000 0384         if (r < 2) r = 2;
	SBIW R26,2
	BRGE _0xFF
	LDI  R30,LOW(2)
	LDI  R31,HIGH(2)
	STD  Y+6,R30
	STD  Y+6+1,R31
; 0000 0385 
; 0000 0386         cx = clamp_glcd_x(MAPS[idx].basket_x + r);
_0xFF:
	CALL SUBOPT_0x6E
	ADIW R30,9
	CALL __GETW1PF
	LDD  R26,Y+6
	LDD  R27,Y+6+1
	ADD  R26,R30
	ADC  R27,R31
	RCALL _clamp_glcd_x_G000
	STD  Y+10,R30
	STD  Y+10+1,R31
; 0000 0387         cy = phys_to_glcd_y(target_y + (MAPS[idx].basket_h / 2));
	CALL SUBOPT_0x6E
	ADIW R30,13
	CALL __GETW2PF
	CALL SUBOPT_0x51
	CALL SUBOPT_0x1D
	ADD  R26,R30
	ADC  R27,R31
	RCALL _phys_to_glcd_y_G000
	STD  Y+8,R30
	STD  Y+8+1,R31
; 0000 0388 
; 0000 0389         if (cx < r) cx = r;
	LDD  R30,Y+6
	LDD  R31,Y+6+1
	CALL SUBOPT_0x70
	BRGE _0x100
	LDD  R30,Y+6
	LDD  R31,Y+6+1
	STD  Y+10,R30
	STD  Y+10+1,R31
; 0000 038A         if (cx >= SCREEN_W - r) cx = SCREEN_W - 1 - r;
_0x100:
	LDD  R26,Y+6
	LDD  R27,Y+6+1
	LDI  R30,LOW(84)
	LDI  R31,HIGH(84)
	SUB  R30,R26
	SBC  R31,R27
	CALL SUBOPT_0x70
	BRLT _0x101
	LDD  R26,Y+6
	LDD  R27,Y+6+1
	LDI  R30,LOW(83)
	LDI  R31,HIGH(83)
	SUB  R30,R26
	SBC  R31,R27
	STD  Y+10,R30
	STD  Y+10+1,R31
; 0000 038B         if (cy < r) cy = r;
_0x101:
	LDD  R30,Y+6
	LDD  R31,Y+6+1
	LDD  R26,Y+8
	LDD  R27,Y+8+1
	CP   R26,R30
	CPC  R27,R31
	BRGE _0x102
	STD  Y+8,R30
	STD  Y+8+1,R31
; 0000 038C         if (cy >= SCREEN_H - r) cy = SCREEN_H - 1 - r;
_0x102:
	LDD  R26,Y+6
	LDD  R27,Y+6+1
	LDI  R30,LOW(48)
	LDI  R31,HIGH(48)
	SUB  R30,R26
	SBC  R31,R27
	LDD  R26,Y+8
	LDD  R27,Y+8+1
	CP   R26,R30
	CPC  R27,R31
	BRLT _0x103
	LDD  R26,Y+6
	LDD  R27,Y+6+1
	LDI  R30,LOW(47)
	LDI  R31,HIGH(47)
	SUB  R30,R26
	SBC  R31,R27
	STD  Y+8,R30
	STD  Y+8+1,R31
; 0000 038D 
; 0000 038E         fb_circle(cx, cy, r);
_0x103:
	LDD  R30,Y+10
	LDD  R31,Y+10+1
	ST   -Y,R31
	ST   -Y,R30
	LDD  R30,Y+10
	LDD  R31,Y+10+1
	CALL SUBOPT_0x62
	RCALL _fb_circle_G000
; 0000 038F     }
_0xFE:
; 0000 0390 }
	CALL __LOADLOCR6
	ADIW R28,15
	RET
; .FEND
;
;static void glcd_draw_ball(void) {
; 0000 0392 static void glcd_draw_ball(void) {
_glcd_draw_ball_G000:
; .FSTART _glcd_draw_ball_G000
; 0000 0393     int gx, gy;
; 0000 0394     int size, half, x0, y0;
; 0000 0395 
; 0000 0396     if (game_state != ST_FLY && game_state != ST_RESULT) return;
	SBIW R28,6
	CALL __SAVELOCR6
;	gx -> R16,R17
;	gy -> R18,R19
;	size -> R20,R21
;	half -> Y+10
;	x0 -> Y+8
;	y0 -> Y+6
	LDI  R30,LOW(1)
	CP   R30,R9
	BREQ _0x105
	LDI  R30,LOW(2)
	CP   R30,R9
	BRNE _0x106
_0x105:
	RJMP _0x104
_0x106:
	RJMP _0x20C0008
; 0000 0397 
; 0000 0398     // Hinh vuong co canh bang chieu rong vat can Map 2 (MAPS[1].wall_w = 3 pixel)
; 0000 0399     size = MAPS[1].wall_w;
_0x104:
	__POINTW1FN _MAPS,25
	CALL __GETW1PF
	MOVW R20,R30
; 0000 039A     if (size < 1) size = 1;
	__CPWRN 20,21,1
	BRGE _0x107
	__GETWRN 20,21,1
; 0000 039B     half = size / 2;
_0x107:
	MOVW R26,R20
	CALL SUBOPT_0x51
	STD  Y+10,R30
	STD  Y+10+1,R31
; 0000 039C 
; 0000 039D     gx = (int)(ball_x + 0.5f);
	CALL SUBOPT_0x2E
	CALL SUBOPT_0x67
	MOVW R16,R30
; 0000 039E     gy = (SCREEN_H - 1) - (int)(ball_y + 0.5f);
	CALL SUBOPT_0x38
	CALL SUBOPT_0x67
	CLR  R22
	CLR  R23
	LDI  R26,LOW(47)
	LDI  R27,HIGH(47)
	SUB  R26,R30
	SBC  R27,R31
	MOVW R18,R26
; 0000 039F 
; 0000 03A0     if (gx >= 0 && gx < SCREEN_W && gy >= 0 && gy < SCREEN_H) {
	TST  R17
	BRMI _0x109
	__CPWRN 16,17,84
	BRGE _0x109
	TST  R19
	BRMI _0x109
	__CPWRN 18,19,48
	BRLT _0x10A
_0x109:
	RJMP _0x108
_0x10A:
; 0000 03A1         x0 = gx - half;
	LDD  R26,Y+10
	LDD  R27,Y+10+1
	MOVW R30,R16
	SUB  R30,R26
	SBC  R31,R27
	STD  Y+8,R30
	STD  Y+8+1,R31
; 0000 03A2         y0 = gy - half;
	MOVW R30,R18
	SUB  R30,R26
	SBC  R31,R27
	STD  Y+6,R30
	STD  Y+6+1,R31
; 0000 03A3         if (x0 < 0) x0 = 0;
	LDD  R26,Y+9
	TST  R26
	BRPL _0x10B
	LDI  R30,LOW(0)
	STD  Y+8,R30
	STD  Y+8+1,R30
; 0000 03A4         if (x0 > SCREEN_W - size) x0 = SCREEN_W - size;
_0x10B:
	LDI  R30,LOW(84)
	LDI  R31,HIGH(84)
	SUB  R30,R20
	SBC  R31,R21
	LDD  R26,Y+8
	LDD  R27,Y+8+1
	CP   R30,R26
	CPC  R31,R27
	BRGE _0x10C
	LDI  R30,LOW(84)
	LDI  R31,HIGH(84)
	SUB  R30,R20
	SBC  R31,R21
	STD  Y+8,R30
	STD  Y+8+1,R31
; 0000 03A5         if (y0 < 0) y0 = 0;
_0x10C:
	LDD  R26,Y+7
	TST  R26
	BRPL _0x10D
	LDI  R30,LOW(0)
	STD  Y+6,R30
	STD  Y+6+1,R30
; 0000 03A6         if (y0 > SCREEN_H - size) y0 = SCREEN_H - size;
_0x10D:
	LDI  R30,LOW(48)
	LDI  R31,HIGH(48)
	SUB  R30,R20
	SBC  R31,R21
	LDD  R26,Y+6
	LDD  R27,Y+6+1
	CP   R30,R26
	CPC  R31,R27
	BRGE _0x10E
	LDI  R30,LOW(48)
	LDI  R31,HIGH(48)
	SUB  R30,R20
	SBC  R31,R21
	STD  Y+6,R30
	STD  Y+6+1,R31
; 0000 03A7 
; 0000 03A8         fb_bar(x0, y0, x0 + size - 1, y0 + size - 1);
_0x10E:
	LDD  R30,Y+8
	LDD  R31,Y+8+1
	ST   -Y,R31
	ST   -Y,R30
	LDD  R30,Y+8
	LDD  R31,Y+8+1
	ST   -Y,R31
	ST   -Y,R30
	CALL SUBOPT_0x71
	ST   -Y,R27
	ST   -Y,R26
	CALL SUBOPT_0x71
	RCALL _fb_bar_G000
; 0000 03A9     }
; 0000 03AA }
_0x108:
_0x20C0008:
	CALL __LOADLOCR6
_0x20C0009:
	ADIW R28,12
	RET
; .FEND
;
;void glcd_render_frame(void) {
; 0000 03AC void glcd_render_frame(void) {
_glcd_render_frame:
; .FSTART _glcd_render_frame
; 0000 03AD     unsigned char idx;
; 0000 03AE 
; 0000 03AF     idx = (map_id >= 1 && map_id <= 3) ? (map_id - 1) : 0;
	ST   -Y,R17
;	idx -> R17
	LDI  R30,LOW(1)
	CP   R11,R30
	BRLO _0x10F
	LDI  R30,LOW(3)
	CP   R30,R11
	BRSH _0x110
_0x10F:
	RJMP _0x111
_0x110:
	MOV  R30,R11
	LDI  R31,0
	SBIW R30,1
	RJMP _0x112
_0x111:
	LDI  R30,LOW(0)
_0x112:
	MOV  R17,R30
; 0000 03B0 
; 0000 03B1     fb_clear();
	RCALL _fb_clear_G000
; 0000 03B2     fb_line(0, SCREEN_H - 1, SCREEN_W - 1, SCREEN_H - 1);
	LDI  R30,LOW(0)
	LDI  R31,HIGH(0)
	ST   -Y,R31
	ST   -Y,R30
	LDI  R30,LOW(47)
	LDI  R31,HIGH(47)
	ST   -Y,R31
	ST   -Y,R30
	LDI  R30,LOW(83)
	LDI  R31,HIGH(83)
	ST   -Y,R31
	ST   -Y,R30
	LDI  R26,LOW(47)
	LDI  R27,0
	RCALL _fb_line_G000
; 0000 03B3     glcd_draw_wall(idx);
	MOV  R26,R17
	RCALL _glcd_draw_wall_G000
; 0000 03B4     glcd_draw_target(idx);
	MOV  R26,R17
	RCALL _glcd_draw_target_G000
; 0000 03B5     glcd_draw_cannon();
	RCALL _glcd_draw_cannon_G000
; 0000 03B6     glcd_draw_ball();
	RCALL _glcd_draw_ball_G000
; 0000 03B7 
; 0000 03B8     nokia_flush();
	RCALL _nokia_flush_G000
; 0000 03B9     glcd_dirty = 0;
	CLR  R6
; 0000 03BA }
	RJMP _0x20C0007
; .FEND
;
;
;// NHOM 5: HIEN THI PHU & TIN HIEU BAO HIEU
;void feedback_init(void) {
; 0000 03BE void feedback_init(void) {
_feedback_init:
; .FSTART _feedback_init
; 0000 03BF     lcd_init(16);
	LDI  R26,LOW(16)
	CALL _lcd_init
; 0000 03C0     lcd_clear();
	CALL _lcd_clear
; 0000 03C1     lcd_gotoxy(0, 0);
	LDI  R30,LOW(0)
	ST   -Y,R30
	LDI  R26,LOW(0)
	CALL _lcd_gotoxy
; 0000 03C2 
; 0000 03C3     PORTF = 0x00;
	CALL SUBOPT_0x6
; 0000 03C4     DDRF  = 0xFF;
; 0000 03C5 
; 0000 03C6     DDRD.3 = 1; DDRA.7 = 1; DDRD.1 = 1; DDRD.2 = 1;
	SBI  0x11,3
	SBI  0x1A,7
	SBI  0x11,1
	SBI  0x11,2
; 0000 03C7     PORTD.3 = 1; PORTA.7 = 1; PORTD.1 = 1; PORTD.2 = 1;
	SBI  0x12,3
	SBI  0x1B,7
	SBI  0x12,1
	SBI  0x12,2
; 0000 03C8 
; 0000 03C9     DDRD.4 = 1; DDRD.5 = 1; DDRD.6 = 1;
	SBI  0x11,4
	SBI  0x11,5
	SBI  0x11,6
; 0000 03CA     PORTD.4 = 0; PORTD.5 = 0; PORTD.6 = 0;
	CBI  0x12,4
	CBI  0x12,5
	CBI  0x12,6
; 0000 03CB 
; 0000 03CC     DDRC.3 = 1;
	SBI  0x14,3
; 0000 03CD     PORTC.3 = 0;
	CBI  0x15,3
; 0000 03CE }
	RET
; .FEND
;
;void lcd_update_status(void) {
; 0000 03D0 void lcd_update_status(void) {
_lcd_update_status:
; .FSTART _lcd_update_status
; 0000 03D1     char mode;
; 0000 03D2 
; 0000 03D3     if (lcd_dirty) {
	ST   -Y,R17
;	mode -> R17
	TST  R7
	BRNE PC+2
	RJMP _0x134
; 0000 03D4         mode = (auto_mode == 1) ? 'A' : 'M';
	LDI  R30,LOW(1)
	CP   R30,R8
	BRNE _0x135
	LDI  R30,LOW(65)
	RJMP _0x136
_0x135:
	LDI  R30,LOW(77)
_0x136:
	MOV  R17,R30
; 0000 03D5 
; 0000 03D6         lcd_gotoxy(0, 0);
	LDI  R30,LOW(0)
	ST   -Y,R30
	LDI  R26,LOW(0)
	CALL _lcd_gotoxy
; 0000 03D7         sprintf(lcd_buf, "M:%c A:%-2d Map:%d  ", mode, angle, map_id);
	LDI  R30,LOW(_lcd_buf)
	LDI  R31,HIGH(_lcd_buf)
	ST   -Y,R31
	ST   -Y,R30
	__POINTW1FN _0x0,0
	ST   -Y,R31
	ST   -Y,R30
	MOV  R30,R17
	CALL SUBOPT_0x72
	MOVW R30,R12
	CALL __CWD1
	CALL __PUTPARD1
	MOV  R30,R11
	CALL SUBOPT_0x72
	LDI  R24,12
	CALL _sprintf
	ADIW R28,16
; 0000 03D8         lcd_puts(lcd_buf);
	LDI  R26,LOW(_lcd_buf)
	LDI  R27,HIGH(_lcd_buf)
	CALL _lcd_puts
; 0000 03D9 
; 0000 03DA         lcd_gotoxy(0, 1);
	LDI  R30,LOW(0)
	ST   -Y,R30
	LDI  R26,LOW(1)
	CALL _lcd_gotoxy
; 0000 03DB         if (last_result == 1) {
	LDI  R30,LOW(1)
	CP   R30,R10
	BRNE _0x138
; 0000 03DC             sprintf(lcd_buf2, "Luc:%d TRUNG     ", power_lvl);
	CALL SUBOPT_0x73
	__POINTW1FN _0x0,21
	RJMP _0x19F
; 0000 03DD         } else if (last_result == 2) {
_0x138:
	LDI  R30,LOW(2)
	CP   R30,R10
	BRNE _0x13A
; 0000 03DE             sprintf(lcd_buf2, "Luc:%d TRUOT     ", power_lvl);
	CALL SUBOPT_0x73
	__POINTW1FN _0x0,39
	RJMP _0x19F
; 0000 03DF         } else {
_0x13A:
; 0000 03E0             sprintf(lcd_buf2, "Luc:%d CHO       ", power_lvl);
	CALL SUBOPT_0x73
	__POINTW1FN _0x0,57
_0x19F:
	ST   -Y,R31
	ST   -Y,R30
	LDS  R30,_power_lvl
	CALL SUBOPT_0x72
	LDI  R24,4
	CALL _sprintf
	ADIW R28,8
; 0000 03E1         }
; 0000 03E2         lcd_puts(lcd_buf2);
	LDI  R26,LOW(_lcd_buf2)
	LDI  R27,HIGH(_lcd_buf2)
	CALL _lcd_puts
; 0000 03E3 
; 0000 03E4         lcd_dirty = 0;
	CLR  R7
; 0000 03E5     }
; 0000 03E6 }
_0x134:
_0x20C0007:
	LD   R17,Y+
	RET
; .FEND
;
;flash unsigned char seg7[10] = {0xFC, 0x60, 0xDA, 0xF2, 0x66, 0xB6, 0xBE, 0xE0, 0xFE, 0xF6};
;
;// Quet LED 7 doan chuan board QG.20.07: 2 den trai = Diem | 2 den phai = Luot ban
;void led7_scan_once(unsigned char pos) {
; 0000 03EB void led7_scan_once(unsigned char pos) {
_led7_scan_once:
; .FSTART _led7_scan_once
; 0000 03EC     unsigned char s, pf;
; 0000 03ED 
; 0000 03EE     PORTF = 0x00; // Tat digit cu truoc khi doi thanh LED de tranh lem net
	ST   -Y,R26
	ST   -Y,R17
	ST   -Y,R16
;	pos -> Y+2
;	s -> R17
;	pf -> R16
	LDI  R30,LOW(0)
	STS  98,R30
; 0000 03EF 
; 0000 03F0     s  = seg7[digit[pos]];
	LDD  R30,Y+2
	LDI  R31,0
	SUBI R30,LOW(-_digit)
	SBCI R31,HIGH(-_digit)
	LD   R30,Z
	LDI  R31,0
	SUBI R30,LOW(-_seg7*2)
	SBCI R31,HIGH(-_seg7*2)
	LPM  R17,Z
; 0000 03F1     pf = 0x00;
	LDI  R16,LOW(0)
; 0000 03F2 
; 0000 03F3     if (!(s & 0x80)) pf |= (1U << 1); // a  -> PF1
	SBRS R17,7
	ORI  R16,LOW(2)
; 0000 03F4     if (!(s & 0x40)) pf |= (1U << 5); // b  -> PF5
	SBRS R17,6
	ORI  R16,LOW(32)
; 0000 03F5     if (!(s & 0x04)) pf |= (1U << 2); // f  -> PF2
	SBRS R17,2
	ORI  R16,LOW(4)
; 0000 03F6     if (!(s & 0x01)) pf |= (1U << 7); // dp -> PF7
	SBRS R17,0
	ORI  R16,LOW(128)
; 0000 03F7 
; 0000 03F8     PORTA.7 = (s & 0x20) ? 0 : 1;     // c  -> PA7
	SBRS R17,5
	RJMP _0x140
	LDI  R30,LOW(0)
	RJMP _0x141
_0x140:
	LDI  R30,LOW(1)
_0x141:
	CPI  R30,0
	BRNE _0x143
	CBI  0x1B,7
	RJMP _0x144
_0x143:
	SBI  0x1B,7
_0x144:
; 0000 03F9     PORTD.1 = (s & 0x10) ? 0 : 1;     // d  -> PD1
	SBRS R17,4
	RJMP _0x145
	LDI  R30,LOW(0)
	RJMP _0x146
_0x145:
	LDI  R30,LOW(1)
_0x146:
	CPI  R30,0
	BRNE _0x148
	CBI  0x12,1
	RJMP _0x149
_0x148:
	SBI  0x12,1
_0x149:
; 0000 03FA     PORTD.2 = (s & 0x08) ? 0 : 1;     // e  -> PD2
	SBRS R17,3
	RJMP _0x14A
	LDI  R30,LOW(0)
	RJMP _0x14B
_0x14A:
	LDI  R30,LOW(1)
_0x14B:
	CPI  R30,0
	BRNE _0x14D
	CBI  0x12,2
	RJMP _0x14E
_0x14D:
	SBI  0x12,2
_0x14E:
; 0000 03FB     PORTD.3 = (s & 0x02) ? 0 : 1;     // g  -> PD3
	SBRS R17,1
	RJMP _0x14F
	LDI  R30,LOW(0)
	RJMP _0x150
_0x14F:
	LDI  R30,LOW(1)
_0x150:
	CPI  R30,0
	BRNE _0x152
	CBI  0x12,3
	RJMP _0x153
_0x152:
	SBI  0x12,3
_0x153:
; 0000 03FC 
; 0000 03FD     switch (pos) {
	LDD  R30,Y+2
	LDI  R31,0
; 0000 03FE         case 0: pf |= (1U << 0); break; // LED1 -> PF0
	SBIW R30,0
	BRNE _0x157
	ORI  R16,LOW(1)
	RJMP _0x156
; 0000 03FF         case 1: pf |= (1U << 3); break; // LED2 -> PF3
_0x157:
	CPI  R30,LOW(0x1)
	LDI  R26,HIGH(0x1)
	CPC  R31,R26
	BRNE _0x158
	ORI  R16,LOW(8)
	RJMP _0x156
; 0000 0400         case 2: pf |= (1U << 4); break; // LED3 -> PF4
_0x158:
	CPI  R30,LOW(0x2)
	LDI  R26,HIGH(0x2)
	CPC  R31,R26
	BRNE _0x159
	ORI  R16,LOW(16)
	RJMP _0x156
; 0000 0401         case 3: pf |= (1U << 6); break; // LED4 -> PF6
_0x159:
	CPI  R30,LOW(0x3)
	LDI  R26,HIGH(0x3)
	CPC  R31,R26
	BRNE _0x156
	ORI  R16,LOW(64)
; 0000 0402     }
_0x156:
; 0000 0403 
; 0000 0404     PORTF = pf;
	STS  98,R16
; 0000 0405 }
	LDD  R17,Y+1
	LDD  R16,Y+0
	JMP  _0x20C0005
; .FEND
;
;void led7_set(unsigned char sc, unsigned char sh) {
; 0000 0407 void led7_set(unsigned char sc, unsigned char sh) {
_led7_set:
; .FSTART _led7_set
; 0000 0408     if (sc > 99) sc = 99;
	ST   -Y,R26
;	sc -> Y+1
;	sh -> Y+0
	LDD  R26,Y+1
	CPI  R26,LOW(0x64)
	BRLO _0x15B
	LDI  R30,LOW(99)
	STD  Y+1,R30
; 0000 0409     if (sh > 99) sh = 99;
_0x15B:
	LD   R26,Y
	CPI  R26,LOW(0x64)
	BRLO _0x15C
	LDI  R30,LOW(99)
	ST   Y,R30
; 0000 040A     digit[0] = sc / 10; digit[1] = sc % 10;
_0x15C:
	LDD  R26,Y+1
	LDI  R27,0
	LDI  R30,LOW(10)
	LDI  R31,HIGH(10)
	CALL __DIVW21
	STS  _digit,R30
	LDD  R26,Y+1
	CLR  R27
	LDI  R30,LOW(10)
	LDI  R31,HIGH(10)
	CALL __MODW21
	__PUTB1MN _digit,1
; 0000 040B     digit[2] = sh / 10; digit[3] = sh % 10;
	LD   R26,Y
	LDI  R27,0
	LDI  R30,LOW(10)
	LDI  R31,HIGH(10)
	CALL __DIVW21
	__PUTB1MN _digit,2
	LD   R26,Y
	CLR  R27
	LDI  R30,LOW(10)
	LDI  R31,HIGH(10)
	CALL __MODW21
	__PUTB1MN _digit,3
; 0000 040C }
	JMP  _0x20C0006
; .FEND
;
;
;// NGAT TIMER0 (2ms QUET 1 LED 7 DOAN -> 125Hz, 20ms TAO NHIP GAME)
;volatile unsigned char tick_flag = 0;
;
;void timer0_ovf_init(void) {
; 0000 0412 void timer0_ovf_init(void) {
_timer0_ovf_init:
; .FSTART _timer0_ovf_init
; 0000 0413     TCCR0 = (1 << CS02);   // Bo chia 64 (o 8MHz: 1 tick = 8us)
	LDI  R30,LOW(4)
	OUT  0x33,R30
; 0000 0414     TCNT0 = 0x06;          // 250 * 8us = 2ms moi lan quet 1 so
	LDI  R30,LOW(6)
	OUT  0x32,R30
; 0000 0415     TIMSK |= (1 << TOIE0);
	IN   R30,0x37
	ORI  R30,1
	OUT  0x37,R30
; 0000 0416     #asm("sei")
	sei
; 0000 0417 }
	RET
; .FEND
;
;interrupt [TIM0_OVF] void timer0_ovf_isr(void) {
; 0000 0419 interrupt [17] void timer0_ovf_isr(void) {
_timer0_ovf_isr:
; .FSTART _timer0_ovf_isr
	ST   -Y,R0
	ST   -Y,R1
	ST   -Y,R15
	ST   -Y,R22
	ST   -Y,R23
	ST   -Y,R24
	ST   -Y,R25
	ST   -Y,R26
	ST   -Y,R27
	ST   -Y,R30
	ST   -Y,R31
	IN   R30,SREG
	ST   -Y,R30
; 0000 041A     static unsigned char digit_idx = 0;
; 0000 041B     static unsigned char sub_tick  = 0;
; 0000 041C 
; 0000 041D     TCNT0 = 0x06;
	LDI  R30,LOW(6)
	OUT  0x32,R30
; 0000 041E 
; 0000 041F     led7_scan_once(digit_idx);
	LDS  R26,_digit_idx_S0000028000
	RCALL _led7_scan_once
; 0000 0420     digit_idx = (digit_idx + 1) & 3;
	LDS  R30,_digit_idx_S0000028000
	SUBI R30,-LOW(1)
	ANDI R30,LOW(0x3)
	STS  _digit_idx_S0000028000,R30
; 0000 0421 
; 0000 0422     if (++sub_tick >= 10) { // 10 * 2ms = 20ms nhip game
	LDS  R26,_sub_tick_S0000028000
	SUBI R26,-LOW(1)
	STS  _sub_tick_S0000028000,R26
	CPI  R26,LOW(0xA)
	BRLO _0x15D
; 0000 0423         sub_tick  = 0;
	LDI  R30,LOW(0)
	STS  _sub_tick_S0000028000,R30
; 0000 0424         tick_flag = 1;
	LDI  R30,LOW(1)
	STS  _tick_flag,R30
; 0000 0425     }
; 0000 0426 }
_0x15D:
	LD   R30,Y+
	OUT  SREG,R30
	LD   R31,Y+
	LD   R30,Y+
	LD   R27,Y+
	LD   R26,Y+
	LD   R25,Y+
	LD   R24,Y+
	LD   R23,Y+
	LD   R22,Y+
	LD   R15,Y+
	LD   R1,Y+
	LD   R0,Y+
	RETI
; .FEND
;
;void rgb_set_state(unsigned char state) {
; 0000 0428 void rgb_set_state(unsigned char state) {
_rgb_set_state:
; .FSTART _rgb_set_state
; 0000 0429     LED_R = 0; LED_G = 0; LED_B = 0;
	ST   -Y,R26
;	state -> Y+0
	CBI  0x12,4
	CBI  0x12,5
	CBI  0x12,6
; 0000 042A 
; 0000 042B     if (state == 0)      LED_B = 1;
	LD   R30,Y
	CPI  R30,0
	BRNE _0x164
	SBI  0x12,6
; 0000 042C     else if (state == 1) LED_G = 1;
	RJMP _0x167
_0x164:
	LD   R26,Y
	CPI  R26,LOW(0x1)
	BRNE _0x168
	SBI  0x12,5
; 0000 042D     else if (state == 2) LED_R = 1;
	RJMP _0x16B
_0x168:
	LD   R26,Y
	CPI  R26,LOW(0x2)
	BRNE _0x16C
	SBI  0x12,4
; 0000 042E }
_0x16C:
_0x16B:
_0x167:
	JMP  _0x20C0004
; .FEND
;
;
;// 6. HAM MAIN
;void main(void) {
; 0000 0432 void main(void) {
_main:
; .FSTART _main
; 0000 0433     unsigned char saved_sreg, have_tick;
; 0000 0434     unsigned char result, reset_requested;
; 0000 0435     unsigned char glcd_skip = 0;
; 0000 0436 
; 0000 0437     system_init();
;	saved_sreg -> R17
;	have_tick -> R16
;	result -> R19
;	reset_requested -> R18
;	glcd_skip -> R21
	LDI  R21,0
	CALL _system_init
; 0000 0438     game_reset();
	CALL _game_reset
; 0000 0439     led7_set(score, shots);
	CALL SUBOPT_0x1
; 0000 043A 
; 0000 043B     while (1) {
_0x16F:
; 0000 043C         saved_sreg = SREG;
	IN   R17,63
; 0000 043D         #asm("cli")
	cli
; 0000 043E         have_tick = tick_flag;
	LDS  R16,_tick_flag
; 0000 043F         tick_flag = 0;
	LDI  R30,LOW(0)
	STS  _tick_flag,R30
; 0000 0440         SREG = saved_sreg;
	OUT  0x3F,R17
; 0000 0441 
; 0000 0442         if (!have_tick) continue;
	CPI  R16,0
	BREQ _0x16F
; 0000 0443 
; 0000 0444         if (state_timer != 0) --state_timer;
	LDS  R30,_state_timer
	CPI  R30,0
	BREQ _0x173
	LDS  R30,_state_timer
	SUBI R30,LOW(1)
	STS  _state_timer,R30
; 0000 0445 
; 0000 0446         if (relay_timer != 0) {
_0x173:
	LDS  R30,_relay_timer
	CPI  R30,0
	BREQ _0x174
; 0000 0447             --relay_timer;
	LDS  R30,_relay_timer
	SUBI R30,LOW(1)
	STS  _relay_timer,R30
; 0000 0448             if (relay_timer == 0) RELAY1 = 0;
	LDS  R30,_relay_timer
	CPI  R30,0
	BRNE _0x175
	CBI  0x15,3
; 0000 0449         }
_0x175:
; 0000 044A 
; 0000 044B         input_update();
_0x174:
	CALL _input_update
; 0000 044C         reset_requested = (key_event == 9);
	MOV  R26,R4
	LDI  R30,LOW(9)
	CALL __EQB12
	MOV  R18,R30
; 0000 044D         if (reset_requested) btn_event = 0;
	CPI  R18,0
	BREQ _0x178
	CLR  R5
; 0000 044E         if (game_state == ST_AIM || reset_requested) handle_keypad();
_0x178:
	TST  R9
	BREQ _0x17A
	CPI  R18,0
	BREQ _0x179
_0x17A:
	CALL _handle_keypad
; 0000 044F         key_event = 0;
_0x179:
	CLR  R4
; 0000 0450 
; 0000 0451         if (!reset_requested) {
	CPI  R18,0
	BREQ PC+2
	RJMP _0x17C
; 0000 0452             switch (game_state) {
	MOV  R30,R9
	LDI  R31,0
; 0000 0453                 case ST_AIM:
	SBIW R30,0
	BRNE _0x180
; 0000 0454                     physics_update_target();
	CALL _physics_update_target
; 0000 0455 
; 0000 0456                     if (auto_mode) {
	TST  R8
	BREQ _0x181
; 0000 0457                         auto_step();
	CALL _auto_step
; 0000 0458                     } else {
	RJMP _0x182
_0x181:
; 0000 0459                         switch (btn_event) {
	MOV  R30,R5
	LDI  R31,0
; 0000 045A                             case 1: trigger_fire(); break;
	CPI  R30,LOW(0x1)
	LDI  R26,HIGH(0x1)
	CPC  R31,R26
	BRNE _0x186
	CALL _trigger_fire
	RJMP _0x185
; 0000 045B                             case 2: physics_set_angle(1); break;
_0x186:
	CPI  R30,LOW(0x2)
	LDI  R26,HIGH(0x2)
	CPC  R31,R26
	BRNE _0x187
	LDI  R26,LOW(1)
	LDI  R27,0
	RJMP _0x1A0
; 0000 045C                             case 3: physics_set_angle(-1); break;
_0x187:
	CPI  R30,LOW(0x3)
	LDI  R26,HIGH(0x3)
	CPC  R31,R26
	BRNE _0x185
	LDI  R26,LOW(65535)
	LDI  R27,HIGH(65535)
_0x1A0:
	CALL _physics_set_angle
; 0000 045D                         }
_0x185:
; 0000 045E                     }
_0x182:
; 0000 045F 
; 0000 0460                     if (game_state == ST_FLY) {
	LDI  R30,LOW(1)
	CP   R30,R9
	BRNE _0x189
; 0000 0461                         lcd_dirty = 1;
	CALL SUBOPT_0x3
; 0000 0462                         glcd_dirty = 1;
; 0000 0463                     }
; 0000 0464                     break;
_0x189:
	RJMP _0x17F
; 0000 0465 
; 0000 0466                 case ST_FLY:
_0x180:
	CPI  R30,LOW(0x1)
	LDI  R26,HIGH(0x1)
	CPC  R31,R26
	BRNE _0x18A
; 0000 0467                     physics_update_target();
	CALL _physics_update_target
; 0000 0468                     physics_update_ball();
	RCALL _physics_update_ball
; 0000 0469                     result = physics_check_collision();
	RCALL _physics_check_collision
	MOV  R19,R30
; 0000 046A 
; 0000 046B                     if (result != COLLISION_NONE) {
	CPI  R19,0
	BREQ _0x18B
; 0000 046C                         if (result == COLLISION_HIT) {
	CPI  R19,1
	BRNE _0x18C
; 0000 046D                             if (score + map_id <= 99) score += map_id;
	LDS  R26,_score
	CLR  R27
	CLR  R30
	ADD  R26,R11
	ADC  R27,R30
	CPI  R26,LOW(0x64)
	LDI  R30,HIGH(0x64)
	CPC  R27,R30
	BRGE _0x18D
	MOV  R30,R11
	LDS  R26,_score
	ADD  R30,R26
	RJMP _0x1A1
; 0000 046E                             else score = 99;
_0x18D:
	LDI  R30,LOW(99)
_0x1A1:
	STS  _score,R30
; 0000 046F                         }
; 0000 0470 
; 0000 0471                         last_result = result;
_0x18C:
	MOV  R10,R19
; 0000 0472                         rgb_set_state(result);
	MOV  R26,R19
	RCALL _rgb_set_state
; 0000 0473                         state_timer = 50;
	LDI  R30,LOW(50)
	STS  _state_timer,R30
; 0000 0474                         game_state = ST_RESULT;
	LDI  R30,LOW(2)
	MOV  R9,R30
; 0000 0475                         lcd_dirty = 1;
	CALL SUBOPT_0x3
; 0000 0476                         glcd_dirty = 1;
; 0000 0477                     }
; 0000 0478                     break;
_0x18B:
	RJMP _0x17F
; 0000 0479 
; 0000 047A                 case ST_RESULT:
_0x18A:
	CPI  R30,LOW(0x2)
	LDI  R26,HIGH(0x2)
	CPC  R31,R26
	BRNE _0x191
; 0000 047B                     if (state_timer == 0) {
	LDS  R30,_state_timer
	CPI  R30,0
	BRNE _0x190
; 0000 047C                         game_state = ST_AIM;
	CLR  R9
; 0000 047D                         last_result = 0;
	CLR  R10
; 0000 047E                         rgb_set_state(0);
	CALL SUBOPT_0x2
; 0000 047F                         lcd_dirty = 1;
; 0000 0480                         glcd_dirty = 1;
; 0000 0481                     }
; 0000 0482                     break;
_0x190:
	RJMP _0x17F
; 0000 0483 
; 0000 0484                 default:
_0x191:
; 0000 0485                     game_reset();
	CALL _game_reset
; 0000 0486                     break;
; 0000 0487             }
_0x17F:
; 0000 0488         }
; 0000 0489 
; 0000 048A         btn_event = 0;
_0x17C:
	CLR  R5
; 0000 048B         led7_set(score, shots);
	CALL SUBOPT_0x1
; 0000 048C 
; 0000 048D         lcd_update_status();
	RCALL _lcd_update_status
; 0000 048E         if (glcd_dirty) {
	TST  R6
	BREQ _0x192
; 0000 048F             if (game_state == ST_FLY) {
	LDI  R30,LOW(1)
	CP   R30,R9
	BRNE _0x193
; 0000 0490                 if (++glcd_skip >= 2) {
	SUBI R21,-LOW(1)
	CPI  R21,2
	BRLO _0x194
; 0000 0491                     glcd_skip = 0;
	LDI  R21,LOW(0)
; 0000 0492                     glcd_render_frame();
	RCALL _glcd_render_frame
; 0000 0493                 }
; 0000 0494             } else {
_0x194:
	RJMP _0x195
_0x193:
; 0000 0495                 glcd_skip = 0;
	LDI  R21,LOW(0)
; 0000 0496                 glcd_render_frame();
	RCALL _glcd_render_frame
; 0000 0497             }
_0x195:
; 0000 0498         }
; 0000 0499     }
_0x192:
	RJMP _0x16F
; 0000 049A }
_0x196:
	RJMP _0x196
; .FEND
	#ifndef __SLEEP_DEFINED__
	#define __SLEEP_DEFINED__
	.EQU __se_bit=0x20
	.EQU __sm_mask=0x1C
	.EQU __sm_powerdown=0x10
	.EQU __sm_powersave=0x18
	.EQU __sm_standby=0x14
	.EQU __sm_ext_standby=0x1C
	.EQU __sm_adc_noise_red=0x08
	.SET power_ctrl_reg=mcucr
	#endif

	.DSEG

	.CSEG
__lcd_write_nibble_G100:
; .FSTART __lcd_write_nibble_G100
	ST   -Y,R26
	LD   R30,Y
	ANDI R30,LOW(0x10)
	BREQ _0x2000004
	SBI  0x1B,3
	RJMP _0x2000005
_0x2000004:
	CBI  0x1B,3
_0x2000005:
	LD   R30,Y
	ANDI R30,LOW(0x20)
	BREQ _0x2000006
	SBI  0x1B,4
	RJMP _0x2000007
_0x2000006:
	CBI  0x1B,4
_0x2000007:
	LD   R30,Y
	ANDI R30,LOW(0x40)
	BREQ _0x2000008
	SBI  0x1B,5
	RJMP _0x2000009
_0x2000008:
	CBI  0x1B,5
_0x2000009:
	LD   R30,Y
	ANDI R30,LOW(0x80)
	BREQ _0x200000A
	SBI  0x1B,6
	RJMP _0x200000B
_0x200000A:
	CBI  0x1B,6
_0x200000B:
	__DELAY_USB 13
	SBI  0x1B,2
	__DELAY_USB 13
	CBI  0x1B,2
	__DELAY_USB 13
	RJMP _0x20C0004
; .FEND
__lcd_write_data:
; .FSTART __lcd_write_data
	ST   -Y,R26
	LD   R26,Y
	RCALL __lcd_write_nibble_G100
    ld    r30,y
    swap  r30
    st    y,r30
	LD   R26,Y
	RCALL __lcd_write_nibble_G100
	__DELAY_USB 133
	RJMP _0x20C0004
; .FEND
_lcd_gotoxy:
; .FSTART _lcd_gotoxy
	ST   -Y,R26
	LD   R30,Y
	LDI  R31,0
	SUBI R30,LOW(-__base_y_G100)
	SBCI R31,HIGH(-__base_y_G100)
	LD   R30,Z
	LDD  R26,Y+1
	ADD  R26,R30
	RCALL __lcd_write_data
	LDD  R30,Y+1
	STS  __lcd_x,R30
	LD   R30,Y
	STS  __lcd_y,R30
_0x20C0006:
	ADIW R28,2
	RET
; .FEND
_lcd_clear:
; .FSTART _lcd_clear
	LDI  R26,LOW(2)
	CALL SUBOPT_0x74
	LDI  R26,LOW(12)
	RCALL __lcd_write_data
	LDI  R26,LOW(1)
	CALL SUBOPT_0x74
	LDI  R30,LOW(0)
	STS  __lcd_y,R30
	STS  __lcd_x,R30
	RET
; .FEND
_lcd_putchar:
; .FSTART _lcd_putchar
	ST   -Y,R26
	LD   R26,Y
	CPI  R26,LOW(0xA)
	BREQ _0x2000011
	LDS  R30,__lcd_maxx
	LDS  R26,__lcd_x
	CP   R26,R30
	BRLO _0x2000010
_0x2000011:
	LDI  R30,LOW(0)
	ST   -Y,R30
	LDS  R26,__lcd_y
	SUBI R26,-LOW(1)
	STS  __lcd_y,R26
	RCALL _lcd_gotoxy
	LD   R26,Y
	CPI  R26,LOW(0xA)
	BRNE _0x2000013
	RJMP _0x20C0004
_0x2000013:
_0x2000010:
	LDS  R30,__lcd_x
	SUBI R30,-LOW(1)
	STS  __lcd_x,R30
	SBI  0x1B,0
	LD   R26,Y
	RCALL __lcd_write_data
	CBI  0x1B,0
	RJMP _0x20C0004
; .FEND
_lcd_puts:
; .FSTART _lcd_puts
	ST   -Y,R27
	ST   -Y,R26
	ST   -Y,R17
_0x2000014:
	LDD  R26,Y+1
	LDD  R27,Y+1+1
	LD   R30,X+
	STD  Y+1,R26
	STD  Y+1+1,R27
	MOV  R17,R30
	CPI  R30,0
	BREQ _0x2000016
	MOV  R26,R17
	RCALL _lcd_putchar
	RJMP _0x2000014
_0x2000016:
	LDD  R17,Y+0
_0x20C0005:
	ADIW R28,3
	RET
; .FEND
_lcd_init:
; .FSTART _lcd_init
	ST   -Y,R26
	SBI  0x1A,3
	SBI  0x1A,4
	SBI  0x1A,5
	SBI  0x1A,6
	SBI  0x1A,2
	SBI  0x1A,0
	SBI  0x1A,1
	CBI  0x1B,2
	CBI  0x1B,0
	CBI  0x1B,1
	LD   R30,Y
	STS  __lcd_maxx,R30
	SUBI R30,-LOW(128)
	__PUTB1MN __base_y_G100,2
	LD   R30,Y
	SUBI R30,-LOW(192)
	__PUTB1MN __base_y_G100,3
	LDI  R26,LOW(20)
	LDI  R27,0
	CALL _delay_ms
	CALL SUBOPT_0x75
	CALL SUBOPT_0x75
	CALL SUBOPT_0x75
	LDI  R26,LOW(32)
	RCALL __lcd_write_nibble_G100
	__DELAY_USW 200
	LDI  R26,LOW(40)
	RCALL __lcd_write_data
	LDI  R26,LOW(4)
	RCALL __lcd_write_data
	LDI  R26,LOW(133)
	RCALL __lcd_write_data
	LDI  R26,LOW(6)
	RCALL __lcd_write_data
	RCALL _lcd_clear
_0x20C0004:
	ADIW R28,1
	RET
; .FEND

	.CSEG
_ftrunc:
; .FSTART _ftrunc
	CALL __PUTPARD2
   ldd  r23,y+3
   ldd  r22,y+2
   ldd  r31,y+1
   ld   r30,y
   bst  r23,7
   lsl  r23
   sbrc r22,7
   sbr  r23,1
   mov  r25,r23
   subi r25,0x7e
   breq __ftrunc0
   brcs __ftrunc0
   cpi  r25,24
   brsh __ftrunc1
   clr  r26
   clr  r27
   clr  r24
__ftrunc2:
   sec
   ror  r24
   ror  r27
   ror  r26
   dec  r25
   brne __ftrunc2
   and  r30,r26
   and  r31,r27
   and  r22,r24
   rjmp __ftrunc1
__ftrunc0:
   clt
   clr  r23
   clr  r30
   clr  r31
   clr  r22
__ftrunc1:
   cbr  r22,0x80
   lsr  r23
   brcc __ftrunc3
   sbr  r22,0x80
__ftrunc3:
   bld  r23,7
   ld   r26,y+
   ld   r27,y+
   ld   r24,y+
   ld   r25,y+
   cp   r30,r26
   cpc  r31,r27
   cpc  r22,r24
   cpc  r23,r25
   bst  r25,7
   ret
; .FEND
_floor:
; .FSTART _floor
	CALL __PUTPARD2
	CALL SUBOPT_0xE
	CALL _ftrunc
	CALL SUBOPT_0xD
    brne __floor1
__floor0:
	CALL SUBOPT_0x17
	RJMP _0x20C0002
__floor1:
    brtc __floor0
	CALL SUBOPT_0x17
	CALL SUBOPT_0x4B
	CALL __SUBF12
	RJMP _0x20C0002
; .FEND
_sin:
; .FSTART _sin
	CALL __PUTPARD2
	SBIW R28,4
	ST   -Y,R17
	LDI  R17,0
	CALL SUBOPT_0x76
	__GETD1N 0x3E22F983
	CALL __MULF12
	CALL SUBOPT_0x77
	RCALL _floor
	CALL SUBOPT_0x76
	CALL SUBOPT_0x20
	CALL SUBOPT_0x77
	__GETD1N 0x3F000000
	CALL __CMPF12
	BREQ PC+2
	BRCC PC+2
	RJMP _0x2020017
	CALL SUBOPT_0x59
	__GETD2N 0x3F000000
	CALL SUBOPT_0x78
	LDI  R17,LOW(1)
_0x2020017:
	CALL SUBOPT_0x76
	__GETD1N 0x3E800000
	CALL __CMPF12
	BREQ PC+2
	BRCC PC+2
	RJMP _0x2020018
	CALL SUBOPT_0x76
	__GETD1N 0x3F000000
	CALL SUBOPT_0x78
_0x2020018:
	CPI  R17,0
	BREQ _0x2020019
	CALL SUBOPT_0x59
	CALL __ANEGF1
	__PUTD1S 5
_0x2020019:
	CALL SUBOPT_0x59
	CALL SUBOPT_0x76
	CALL __MULF12
	__PUTD1S 1
	CALL SUBOPT_0x58
	__GETD2N 0x4226C4B1
	CALL __MULF12
	MOVW R26,R30
	MOVW R24,R22
	__GETD1N 0x422DE51D
	CALL SUBOPT_0x20
	CALL SUBOPT_0x79
	__GETD2N 0x4104534C
	CALL __ADDF12
	CALL SUBOPT_0x76
	CALL __MULF12
	PUSH R23
	PUSH R22
	PUSH R31
	PUSH R30
	CALL SUBOPT_0x58
	__GETD2N 0x3FDEED11
	CALL __ADDF12
	CALL SUBOPT_0x79
	__GETD2N 0x3FA87B5E
	CALL __ADDF12
	POP  R26
	POP  R27
	POP  R24
	POP  R25
	CALL __DIVF21
	LDD  R17,Y+0
_0x20C0003:
	ADIW R28,9
	RET
; .FEND
_cos:
; .FSTART _cos
	CALL __PUTPARD2
	CALL SUBOPT_0xE
	__GETD1N 0x3FC90FDB
	CALL __SUBF12
	MOVW R26,R30
	MOVW R24,R22
	RCALL _sin
_0x20C0002:
	ADIW R28,4
	RET
; .FEND
	#ifndef __SLEEP_DEFINED__
	#define __SLEEP_DEFINED__
	.EQU __se_bit=0x20
	.EQU __sm_mask=0x1C
	.EQU __sm_powerdown=0x10
	.EQU __sm_powersave=0x18
	.EQU __sm_standby=0x14
	.EQU __sm_ext_standby=0x1C
	.EQU __sm_adc_noise_red=0x08
	.SET power_ctrl_reg=mcucr
	#endif

	.CSEG
_put_buff_G102:
; .FSTART _put_buff_G102
	CALL SUBOPT_0x63
	ADIW R26,2
	CALL __GETW1P
	SBIW R30,0
	BREQ _0x2040010
	LDD  R26,Y+2
	LDD  R27,Y+2+1
	ADIW R26,4
	CALL __GETW1P
	MOVW R16,R30
	SBIW R30,0
	BREQ _0x2040012
	__CPWRN 16,17,2
	BRLO _0x2040013
	MOVW R30,R16
	SBIW R30,1
	MOVW R16,R30
	__PUTW1SNS 2,4
_0x2040012:
	LDD  R26,Y+2
	LDD  R27,Y+2+1
	ADIW R26,2
	CALL SUBOPT_0x5A
	SBIW R30,1
	LDD  R26,Y+4
	STD  Z+0,R26
_0x2040013:
	LDD  R26,Y+2
	LDD  R27,Y+2+1
	CALL __GETW1P
	TST  R31
	BRMI _0x2040014
	CALL SUBOPT_0x5A
_0x2040014:
	RJMP _0x2040015
_0x2040010:
	LDD  R26,Y+2
	LDD  R27,Y+2+1
	LDI  R30,LOW(65535)
	LDI  R31,HIGH(65535)
	ST   X+,R30
	ST   X,R31
_0x2040015:
	LDD  R17,Y+1
	LDD  R16,Y+0
	ADIW R28,5
	RET
; .FEND
__print_G102:
; .FSTART __print_G102
	ST   -Y,R27
	ST   -Y,R26
	SBIW R28,6
	CALL __SAVELOCR6
	LDI  R17,0
	LDD  R26,Y+12
	LDD  R27,Y+12+1
	LDI  R30,LOW(0)
	LDI  R31,HIGH(0)
	ST   X+,R30
	ST   X,R31
_0x2040016:
	LDD  R30,Y+18
	LDD  R31,Y+18+1
	ADIW R30,1
	STD  Y+18,R30
	STD  Y+18+1,R31
	SBIW R30,1
	LPM  R30,Z
	MOV  R18,R30
	CPI  R30,0
	BRNE PC+2
	RJMP _0x2040018
	MOV  R30,R17
	CPI  R30,0
	BRNE _0x204001C
	CPI  R18,37
	BRNE _0x204001D
	LDI  R17,LOW(1)
	RJMP _0x204001E
_0x204001D:
	CALL SUBOPT_0x7A
_0x204001E:
	RJMP _0x204001B
_0x204001C:
	CPI  R30,LOW(0x1)
	BRNE _0x204001F
	CPI  R18,37
	BRNE _0x2040020
	CALL SUBOPT_0x7A
	RJMP _0x20400CC
_0x2040020:
	LDI  R17,LOW(2)
	LDI  R20,LOW(0)
	LDI  R16,LOW(0)
	CPI  R18,45
	BRNE _0x2040021
	LDI  R16,LOW(1)
	RJMP _0x204001B
_0x2040021:
	CPI  R18,43
	BRNE _0x2040022
	LDI  R20,LOW(43)
	RJMP _0x204001B
_0x2040022:
	CPI  R18,32
	BRNE _0x2040023
	LDI  R20,LOW(32)
	RJMP _0x204001B
_0x2040023:
	RJMP _0x2040024
_0x204001F:
	CPI  R30,LOW(0x2)
	BRNE _0x2040025
_0x2040024:
	LDI  R21,LOW(0)
	LDI  R17,LOW(3)
	CPI  R18,48
	BRNE _0x2040026
	ORI  R16,LOW(128)
	RJMP _0x204001B
_0x2040026:
	RJMP _0x2040027
_0x2040025:
	CPI  R30,LOW(0x3)
	BREQ PC+2
	RJMP _0x204001B
_0x2040027:
	CPI  R18,48
	BRLO _0x204002A
	CPI  R18,58
	BRLO _0x204002B
_0x204002A:
	RJMP _0x2040029
_0x204002B:
	LDI  R26,LOW(10)
	MUL  R21,R26
	MOV  R21,R0
	MOV  R30,R18
	SUBI R30,LOW(48)
	ADD  R21,R30
	RJMP _0x204001B
_0x2040029:
	MOV  R30,R18
	CPI  R30,LOW(0x63)
	BRNE _0x204002F
	CALL SUBOPT_0x7B
	LDD  R30,Y+16
	LDD  R31,Y+16+1
	LDD  R26,Z+4
	ST   -Y,R26
	CALL SUBOPT_0x7C
	RJMP _0x2040030
_0x204002F:
	CPI  R30,LOW(0x73)
	BRNE _0x2040032
	CALL SUBOPT_0x7B
	CALL SUBOPT_0x7D
	CALL _strlen
	MOV  R17,R30
	RJMP _0x2040033
_0x2040032:
	CPI  R30,LOW(0x70)
	BRNE _0x2040035
	CALL SUBOPT_0x7B
	CALL SUBOPT_0x7D
	CALL _strlenf
	MOV  R17,R30
	ORI  R16,LOW(8)
_0x2040033:
	ORI  R16,LOW(2)
	ANDI R16,LOW(127)
	LDI  R19,LOW(0)
	RJMP _0x2040036
_0x2040035:
	CPI  R30,LOW(0x64)
	BREQ _0x2040039
	CPI  R30,LOW(0x69)
	BRNE _0x204003A
_0x2040039:
	ORI  R16,LOW(4)
	RJMP _0x204003B
_0x204003A:
	CPI  R30,LOW(0x75)
	BRNE _0x204003C
_0x204003B:
	LDI  R30,LOW(_tbl10_G102*2)
	LDI  R31,HIGH(_tbl10_G102*2)
	STD  Y+6,R30
	STD  Y+6+1,R31
	LDI  R17,LOW(5)
	RJMP _0x204003D
_0x204003C:
	CPI  R30,LOW(0x58)
	BRNE _0x204003F
	ORI  R16,LOW(8)
	RJMP _0x2040040
_0x204003F:
	CPI  R30,LOW(0x78)
	BREQ PC+2
	RJMP _0x2040071
_0x2040040:
	LDI  R30,LOW(_tbl16_G102*2)
	LDI  R31,HIGH(_tbl16_G102*2)
	STD  Y+6,R30
	STD  Y+6+1,R31
	LDI  R17,LOW(4)
_0x204003D:
	SBRS R16,2
	RJMP _0x2040042
	CALL SUBOPT_0x7B
	CALL SUBOPT_0x7E
	LDD  R26,Y+11
	TST  R26
	BRPL _0x2040043
	LDD  R30,Y+10
	LDD  R31,Y+10+1
	CALL __ANEGW1
	STD  Y+10,R30
	STD  Y+10+1,R31
	LDI  R20,LOW(45)
_0x2040043:
	CPI  R20,0
	BREQ _0x2040044
	SUBI R17,-LOW(1)
	RJMP _0x2040045
_0x2040044:
	ANDI R16,LOW(251)
_0x2040045:
	RJMP _0x2040046
_0x2040042:
	CALL SUBOPT_0x7B
	CALL SUBOPT_0x7E
_0x2040046:
_0x2040036:
	SBRC R16,0
	RJMP _0x2040047
_0x2040048:
	CP   R17,R21
	BRSH _0x204004A
	SBRS R16,7
	RJMP _0x204004B
	SBRS R16,2
	RJMP _0x204004C
	ANDI R16,LOW(251)
	MOV  R18,R20
	SUBI R17,LOW(1)
	RJMP _0x204004D
_0x204004C:
	LDI  R18,LOW(48)
_0x204004D:
	RJMP _0x204004E
_0x204004B:
	LDI  R18,LOW(32)
_0x204004E:
	CALL SUBOPT_0x7A
	SUBI R21,LOW(1)
	RJMP _0x2040048
_0x204004A:
_0x2040047:
	MOV  R19,R17
	SBRS R16,1
	RJMP _0x204004F
_0x2040050:
	CPI  R19,0
	BREQ _0x2040052
	SBRS R16,3
	RJMP _0x2040053
	LDD  R30,Y+6
	LDD  R31,Y+6+1
	LPM  R18,Z+
	STD  Y+6,R30
	STD  Y+6+1,R31
	RJMP _0x2040054
_0x2040053:
	LDD  R26,Y+6
	LDD  R27,Y+6+1
	LD   R18,X+
	STD  Y+6,R26
	STD  Y+6+1,R27
_0x2040054:
	CALL SUBOPT_0x7A
	CPI  R21,0
	BREQ _0x2040055
	SUBI R21,LOW(1)
_0x2040055:
	SUBI R19,LOW(1)
	RJMP _0x2040050
_0x2040052:
	RJMP _0x2040056
_0x204004F:
_0x2040058:
	LDI  R18,LOW(48)
	LDD  R30,Y+6
	LDD  R31,Y+6+1
	CALL __GETW1PF
	STD  Y+8,R30
	STD  Y+8+1,R31
	LDD  R30,Y+6
	LDD  R31,Y+6+1
	ADIW R30,2
	STD  Y+6,R30
	STD  Y+6+1,R31
_0x204005A:
	LDD  R30,Y+8
	LDD  R31,Y+8+1
	CALL SUBOPT_0x70
	BRLO _0x204005C
	SUBI R18,-LOW(1)
	LDD  R26,Y+8
	LDD  R27,Y+8+1
	LDD  R30,Y+10
	LDD  R31,Y+10+1
	SUB  R30,R26
	SBC  R31,R27
	STD  Y+10,R30
	STD  Y+10+1,R31
	RJMP _0x204005A
_0x204005C:
	CPI  R18,58
	BRLO _0x204005D
	SBRS R16,3
	RJMP _0x204005E
	SUBI R18,-LOW(7)
	RJMP _0x204005F
_0x204005E:
	SUBI R18,-LOW(39)
_0x204005F:
_0x204005D:
	SBRC R16,4
	RJMP _0x2040061
	CPI  R18,49
	BRSH _0x2040063
	LDD  R26,Y+8
	LDD  R27,Y+8+1
	SBIW R26,1
	BRNE _0x2040062
_0x2040063:
	RJMP _0x20400CD
_0x2040062:
	CP   R21,R19
	BRLO _0x2040067
	SBRS R16,0
	RJMP _0x2040068
_0x2040067:
	RJMP _0x2040066
_0x2040068:
	LDI  R18,LOW(32)
	SBRS R16,7
	RJMP _0x2040069
	LDI  R18,LOW(48)
_0x20400CD:
	ORI  R16,LOW(16)
	SBRS R16,2
	RJMP _0x204006A
	ANDI R16,LOW(251)
	ST   -Y,R20
	CALL SUBOPT_0x7C
	CPI  R21,0
	BREQ _0x204006B
	SUBI R21,LOW(1)
_0x204006B:
_0x204006A:
_0x2040069:
_0x2040061:
	CALL SUBOPT_0x7A
	CPI  R21,0
	BREQ _0x204006C
	SUBI R21,LOW(1)
_0x204006C:
_0x2040066:
	SUBI R19,LOW(1)
	LDD  R26,Y+8
	LDD  R27,Y+8+1
	SBIW R26,2
	BRLO _0x2040059
	RJMP _0x2040058
_0x2040059:
_0x2040056:
	SBRS R16,0
	RJMP _0x204006D
_0x204006E:
	CPI  R21,0
	BREQ _0x2040070
	SUBI R21,LOW(1)
	LDI  R30,LOW(32)
	ST   -Y,R30
	CALL SUBOPT_0x7C
	RJMP _0x204006E
_0x2040070:
_0x204006D:
_0x2040071:
_0x2040030:
_0x20400CC:
	LDI  R17,LOW(0)
_0x204001B:
	RJMP _0x2040016
_0x2040018:
	LDD  R26,Y+12
	LDD  R27,Y+12+1
	CALL __GETW1P
	CALL __LOADLOCR6
	ADIW R28,20
	RET
; .FEND
_sprintf:
; .FSTART _sprintf
	PUSH R15
	MOV  R15,R24
	SBIW R28,6
	CALL __SAVELOCR4
	CALL SUBOPT_0x7F
	SBIW R30,0
	BRNE _0x2040072
	LDI  R30,LOW(65535)
	LDI  R31,HIGH(65535)
	RJMP _0x20C0001
_0x2040072:
	MOVW R26,R28
	ADIW R26,6
	CALL __ADDW2R15
	MOVW R16,R26
	CALL SUBOPT_0x7F
	STD  Y+6,R30
	STD  Y+6+1,R31
	LDI  R30,LOW(0)
	STD  Y+8,R30
	STD  Y+8+1,R30
	MOVW R26,R28
	ADIW R26,10
	CALL __ADDW2R15
	CALL __GETW1P
	ST   -Y,R31
	ST   -Y,R30
	ST   -Y,R17
	ST   -Y,R16
	LDI  R30,LOW(_put_buff_G102)
	LDI  R31,HIGH(_put_buff_G102)
	ST   -Y,R31
	ST   -Y,R30
	MOVW R26,R28
	ADIW R26,10
	RCALL __print_G102
	MOVW R18,R30
	LDD  R26,Y+6
	LDD  R27,Y+6+1
	LDI  R30,LOW(0)
	ST   X,R30
	MOVW R30,R18
_0x20C0001:
	CALL __LOADLOCR4
	ADIW R28,10
	POP  R15
	RET
; .FEND

	.CSEG

	.DSEG

	.CSEG

	.CSEG

	.CSEG
_strlen:
; .FSTART _strlen
	ST   -Y,R27
	ST   -Y,R26
    ld   r26,y+
    ld   r27,y+
    clr  r30
    clr  r31
strlen0:
    ld   r22,x+
    tst  r22
    breq strlen1
    adiw r30,1
    rjmp strlen0
strlen1:
    ret
; .FEND
_strlenf:
; .FSTART _strlenf
	ST   -Y,R27
	ST   -Y,R26
    clr  r26
    clr  r27
    ld   r30,y+
    ld   r31,y+
strlenf0:
	lpm  r0,z+
    tst  r0
    breq strlenf1
    adiw r26,1
    rjmp strlenf0
strlenf1:
    movw r30,r26
    ret
; .FEND

	.DSEG
_state_timer:
	.BYTE 0x1
_relay_timer:
	.BYTE 0x1
_auto_angle_dir:
	.BYTE 0x1
_power_lvl:
	.BYTE 0x1
_score:
	.BYTE 0x1
_shots:
	.BYTE 0x1
_ball_x:
	.BYTE 0x4
_ball_y:
	.BYTE 0x4
_vx:
	.BYTE 0x4
_vy:
	.BYTE 0x4
_target_y:
	.BYTE 0x2
_target_dir:
	.BYTE 0x1
_lcd_buf:
	.BYTE 0x11
_lcd_buf2:
	.BYTE 0x11
_current_map:
	.BYTE 0x14
_digit:
	.BYTE 0x4
_auto_scan_cnt_G000:
	.BYTE 0x1
_auto_fire_cnt_G000:
	.BYTE 0x1
_button_filter_G000:
	.BYTE 0x2
_keypad_filter_G000:
	.BYTE 0x2
_repeat_ticks_G000:
	.BYTE 0x1
_previous_target_y_G000:
	.BYTE 0x2
_target_move_ticks_G000:
	.BYTE 0x1
_flight_result_G000:
	.BYTE 0x1
_flight_ticks_G000:
	.BYTE 0x2
_nokia_fb_G000:
	.BYTE 0x1F8
_tick_flag:
	.BYTE 0x1
_digit_idx_S0000028000:
	.BYTE 0x1
_sub_tick_S0000028000:
	.BYTE 0x1
__base_y_G100:
	.BYTE 0x4
__lcd_x:
	.BYTE 0x1
__lcd_y:
	.BYTE 0x1
__lcd_maxx:
	.BYTE 0x1
__seed_G103:
	.BYTE 0x4

	.CSEG
;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:37 WORDS
SUBOPT_0x0:
	__GETD1N 0x40C00000
	STS  _ball_x,R30
	STS  _ball_x+1,R31
	STS  _ball_x+2,R22
	STS  _ball_x+3,R23
	__GETD1N 0x40A00000
	STS  _ball_y,R30
	STS  _ball_y+1,R31
	STS  _ball_y+2,R22
	STS  _ball_y+3,R23
	STS  _vx,R30
	STS  _vx+1,R30
	STS  _vx+2,R30
	STS  _vx+3,R30
	STS  _vy,R30
	STS  _vy+1,R30
	STS  _vy+2,R30
	STS  _vy+3,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:12 WORDS
SUBOPT_0x1:
	LDS  R30,_score
	ST   -Y,R30
	LDS  R26,_shots
	JMP  _led7_set

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:2 WORDS
SUBOPT_0x2:
	LDI  R26,LOW(0)
	CALL _rgb_set_state
	LDI  R30,LOW(1)
	MOV  R7,R30
	MOV  R6,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 5 TIMES, CODE SIZE REDUCTION:5 WORDS
SUBOPT_0x3:
	LDI  R30,LOW(1)
	MOV  R7,R30
	MOV  R6,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x4:
	STS  97,R30
	__DELAY_USB 40
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x5:
	LDI  R30,LOW(0)
	STS  97,R30
	LDI  R30,LOW(21)
	STS  98,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x6:
	LDI  R30,LOW(0)
	STS  98,R30
	LDI  R30,LOW(255)
	STS  97,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 11 TIMES, CODE SIZE REDUCTION:27 WORDS
SUBOPT_0x7:
	LDI  R26,LOW(20)
	MUL  R17,R26
	MOVW R30,R0
	SUBI R30,LOW(-_MAPS*2)
	SBCI R31,HIGH(-_MAPS*2)
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x8:
	__GETW1MN _current_map,15
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x9:
	STS  _target_y,R30
	STS  _target_y+1,R31
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:4 WORDS
SUBOPT_0xA:
	LDS  R30,_target_y
	LDS  R31,_target_y+1
	STS  _previous_target_y_G000,R30
	STS  _previous_target_y_G000+1,R31
	LDI  R30,LOW(0)
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:2 WORDS
SUBOPT_0xB:
	STS  _flight_result_G000,R30
	LDI  R30,LOW(0)
	STS  _flight_ticks_G000,R30
	STS  _flight_ticks_G000+1,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0xC:
	CALL __CWD1
	CALL __ADDD12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 5 TIMES, CODE SIZE REDUCTION:5 WORDS
SUBOPT_0xD:
	CALL __PUTD1S0
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0xE:
	CALL __GETD2S0
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 11 TIMES, CODE SIZE REDUCTION:17 WORDS
SUBOPT_0xF:
	CALL __CWD1
	CALL __CDF1
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x10:
	CALL __MULF12
	__PUTD1S 12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 9 TIMES, CODE SIZE REDUCTION:13 WORDS
SUBOPT_0x11:
	__GETD2S 12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x12:
	RCALL SUBOPT_0x11
	JMP  _sin

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x13:
	__GETD1S 4
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:9 WORDS
SUBOPT_0x14:
	__GETD2N 0x41400000
	CALL __MULF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:9 WORDS
SUBOPT_0x15:
	__GETD2N 0x40C00000
	CALL __ADDF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 6 TIMES, CODE SIZE REDUCTION:27 WORDS
SUBOPT_0x16:
	STS  _ball_x,R30
	STS  _ball_x+1,R31
	STS  _ball_x+2,R22
	STS  _ball_x+3,R23
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 6 TIMES, CODE SIZE REDUCTION:7 WORDS
SUBOPT_0x17:
	CALL __GETD1S0
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:9 WORDS
SUBOPT_0x18:
	__GETD2N 0x40A00000
	CALL __ADDF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 6 TIMES, CODE SIZE REDUCTION:27 WORDS
SUBOPT_0x19:
	STS  _ball_y,R30
	STS  _ball_y+1,R31
	STS  _ball_y+2,R22
	STS  _ball_y+3,R23
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:5 WORDS
SUBOPT_0x1A:
	__GETD2S 8
	CALL __MULF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x1B:
	STS  _vx,R30
	STS  _vx+1,R31
	STS  _vx+2,R22
	STS  _vx+3,R23
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:15 WORDS
SUBOPT_0x1C:
	STS  _vy,R30
	STS  _vy+1,R31
	STS  _vy+2,R22
	STS  _vy+3,R23
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 8 TIMES, CODE SIZE REDUCTION:11 WORDS
SUBOPT_0x1D:
	LDS  R26,_target_y
	LDS  R27,_target_y+1
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x1E:
	__GETD2S 11
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x1F:
	MOVW R26,R30
	MOVW R24,R22
	__GETD1N 0x38D1B717
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 8 TIMES, CODE SIZE REDUCTION:11 WORDS
SUBOPT_0x20:
	CALL __SWAPD12
	CALL __SUBF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:2 WORDS
SUBOPT_0x21:
	__PUTD1SX 104
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:9 WORDS
SUBOPT_0x22:
	__GETD2SX 104
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 7 TIMES, CODE SIZE REDUCTION:21 WORDS
SUBOPT_0x23:
	__GETD1N 0x38D1B717
	CALL __CMPF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 6 TIMES, CODE SIZE REDUCTION:27 WORDS
SUBOPT_0x24:
	__GETD1SX 104
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 7 TIMES, CODE SIZE REDUCTION:57 WORDS
SUBOPT_0x25:
	CALL __MULF12
	LDS  R26,_ball_x
	LDS  R27,_ball_x+1
	LDS  R24,_ball_x+2
	LDS  R25,_ball_x+3
	CALL __ADDF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:9 WORDS
SUBOPT_0x26:
	LDS  R26,_vy
	LDS  R27,_vy+1
	LDS  R24,_vy+2
	LDS  R25,_vy+3
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 7 TIMES, CODE SIZE REDUCTION:57 WORDS
SUBOPT_0x27:
	CALL __MULF12
	LDS  R26,_ball_y
	LDS  R27,_ball_y+1
	LDS  R24,_ball_y+2
	LDS  R25,_ball_y+3
	CALL __ADDF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 6 TIMES, CODE SIZE REDUCTION:27 WORDS
SUBOPT_0x28:
	LDS  R26,_ball_x
	LDS  R27,_ball_x+1
	LDS  R24,_ball_x+2
	LDS  R25,_ball_x+3
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 5 TIMES, CODE SIZE REDUCTION:21 WORDS
SUBOPT_0x29:
	__GETD1SX 100
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 6 TIMES, CODE SIZE REDUCTION:27 WORDS
SUBOPT_0x2A:
	LDS  R26,_ball_y
	LDS  R27,_ball_y+1
	LDS  R24,_ball_y+2
	LDS  R25,_ball_y+3
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 5 TIMES, CODE SIZE REDUCTION:21 WORDS
SUBOPT_0x2B:
	__GETD1SX 96
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 11 TIMES, CODE SIZE REDUCTION:57 WORDS
SUBOPT_0x2C:
	__GETD2SX 92
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 6 TIMES, CODE SIZE REDUCTION:17 WORDS
SUBOPT_0x2D:
	__GETD1N 0xB8D1B717
	CALL __CMPF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x2E:
	LDS  R30,_ball_x
	LDS  R31,_ball_x+1
	LDS  R22,_ball_x+2
	LDS  R23,_ball_x+3
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:11 WORDS
SUBOPT_0x2F:
	MOVW R26,R30
	MOVW R24,R22
	__GETD1SX 92
	CALL __DIVF21
	CALL __PUTPARD1
	LDI  R30,LOW(3)
	ST   -Y,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:11 WORDS
SUBOPT_0x30:
	LDI  R30,LOW(1)
	ST   -Y,R30
	LDI  R30,LOW(0)
	ST   -Y,R30
	MOVW R30,R28
	SUBI R30,LOW(-(83))
	SBCI R31,HIGH(-(83))
	ST   -Y,R31
	ST   -Y,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x31:
	RCALL SUBOPT_0x2C
	RJMP SUBOPT_0x23

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:11 WORDS
SUBOPT_0x32:
	LDI  R30,LOW(255)
	ST   -Y,R30
	LDI  R30,LOW(0)
	ST   -Y,R30
	MOVW R30,R28
	SUBI R30,LOW(-(83))
	SBCI R31,HIGH(-(83))
	ST   -Y,R31
	ST   -Y,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 11 TIMES, CODE SIZE REDUCTION:57 WORDS
SUBOPT_0x33:
	__GETD2SX 88
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 5 TIMES, CODE SIZE REDUCTION:45 WORDS
SUBOPT_0x34:
	CALL __SUBF12
	MOVW R26,R30
	MOVW R24,R22
	__GETD1SX 88
	CALL __DIVF21
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 9 TIMES, CODE SIZE REDUCTION:13 WORDS
SUBOPT_0x35:
	CALL __PUTPARD1
	LDI  R30,LOW(3)
	ST   -Y,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:11 WORDS
SUBOPT_0x36:
	LDI  R30,LOW(0)
	ST   -Y,R30
	LDI  R30,LOW(255)
	ST   -Y,R30
	MOVW R30,R28
	SUBI R30,LOW(-(83))
	SBCI R31,HIGH(-(83))
	ST   -Y,R31
	ST   -Y,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x37:
	RCALL SUBOPT_0x33
	RJMP SUBOPT_0x2D

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x38:
	LDS  R30,_ball_y
	LDS  R31,_ball_y+1
	LDS  R22,_ball_y+2
	LDS  R23,_ball_y+3
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:5 WORDS
SUBOPT_0x39:
	ST   -Y,R30
	MOVW R30,R28
	SUBI R30,LOW(-(83))
	SBCI R31,HIGH(-(83))
	ST   -Y,R31
	ST   -Y,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:9 WORDS
SUBOPT_0x3A:
	__GETD1SX 68
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:90 WORDS
SUBOPT_0x3B:
	CALL __SUBF12
	MOVW R26,R30
	MOVW R24,R22
	__GETD1SX 92
	CALL __DIVF21
	__PUTD1SX 84
	RCALL SUBOPT_0x33
	RJMP SUBOPT_0x27

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:16 WORDS
SUBOPT_0x3C:
	__PUTD1SX 80
	__GETD1S 60
	__GETD2SX 80
	CALL __CMPF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:9 WORDS
SUBOPT_0x3D:
	__GETD1S 56
	__GETD2SX 80
	CALL __CMPF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 8 TIMES, CODE SIZE REDUCTION:53 WORDS
SUBOPT_0x3E:
	__GETD1SX 84
	RJMP SUBOPT_0x35

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:9 WORDS
SUBOPT_0x3F:
	__GETD1SX 64
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:48 WORDS
SUBOPT_0x40:
	__PUTD1SX 84
	RCALL SUBOPT_0x2C
	RJMP SUBOPT_0x25

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:14 WORDS
SUBOPT_0x41:
	__PUTD1SX 80
	RCALL SUBOPT_0x3A
	__GETD2SX 80
	CALL __CMPF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:7 WORDS
SUBOPT_0x42:
	RCALL SUBOPT_0x3F
	__GETD2SX 80
	CALL __CMPF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:13 WORDS
SUBOPT_0x43:
	__GETD1S 52
	__GETD2N 0x3F800000
	CALL __SUBF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:22 WORDS
SUBOPT_0x44:
	__PUTD1SX 80
	__GETD1S 44
	__GETD2N 0x3F800000
	CALL __SUBF12
	__GETD2SX 80
	CALL __CMPF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:15 WORDS
SUBOPT_0x45:
	__GETD1S 40
	__GETD2N 0x3F000000
	CALL __ADDF12
	__GETD2SX 80
	CALL __CMPF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:13 WORDS
SUBOPT_0x46:
	__GETD1S 48
	__GETD2N 0x3F800000
	CALL __ADDF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x47:
	__GETD1S 44
	__GETD2N 0x3F800000
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:4 WORDS
SUBOPT_0x48:
	__PUTD1SX 80
	RJMP SUBOPT_0x43

;OPTIMIZER ADDED SUBROUTINE, CALLED 6 TIMES, CODE SIZE REDUCTION:37 WORDS
SUBOPT_0x49:
	__GETD2SX 80
	CALL __CMPF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x4A:
	__GETD1S 40
	__GETD2N 0x3F800000
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x4B:
	__GETD2N 0x3F800000
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:5 WORDS
SUBOPT_0x4C:
	__GETD2SX 100
	CALL __CMPF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:5 WORDS
SUBOPT_0x4D:
	__GETD2SX 96
	CALL __CMPF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:6 WORDS
SUBOPT_0x4E:
	RCALL SUBOPT_0x29
	RCALL SUBOPT_0x16
	RCALL SUBOPT_0x2B
	RCALL SUBOPT_0x19
	LDI  R30,LOW(1)
	STS  _flight_result_G000,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x4F:
	__GETW2MN _current_map,11
	LDI  R30,LOW(2)
	LDI  R31,HIGH(2)
	CALL __DIVW21
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x50:
	LDS  R30,_previous_target_y_G000
	LDS  R31,_previous_target_y_G000+1
	CALL __CWD1
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x51:
	LDI  R30,LOW(2)
	LDI  R31,HIGH(2)
	CALL __DIVW21
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:5 WORDS
SUBOPT_0x52:
	__GETD2SX 108
	CALL __ADDF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:5 WORDS
SUBOPT_0x53:
	__GETD2N 0x3E147AE1
	CALL __MULF12
	RCALL SUBOPT_0x26
	RJMP SUBOPT_0x20

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:9 WORDS
SUBOPT_0x54:
	__GETD1SX 76
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x55:
	__GETD1SX 72
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x56:
	CALL __ANEGF1
	__GETD2N 0x3F400000
	CALL __MULF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:4 WORDS
SUBOPT_0x57:
	LDI  R31,0
	SBRC R30,7
	SER  R31
	RCALL SUBOPT_0xF
	__GETD2N 0x3A83126F
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x58:
	__GETD1S 1
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x59:
	__GETD1S 5
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x5A:
	LD   R30,X+
	LD   R31,X+
	ADIW R30,1
	ST   -X,R31
	ST   -X,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 8 TIMES, CODE SIZE REDUCTION:11 WORDS
SUBOPT_0x5B:
	ST   -Y,R30
	LDI  R26,LOW(0)
	JMP  _nokia_write_byte_G000

;OPTIMIZER ADDED SUBROUTINE, CALLED 4 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x5C:
	STD  Y+6,R30
	STD  Y+6+1,R31
	LDD  R26,Y+6
	LDD  R27,Y+6+1
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x5D:
	LDD  R26,Y+8
	LDD  R27,Y+8+1
	ADD  R30,R26
	ADC  R31,R27
	STD  Y+8,R30
	STD  Y+8+1,R31
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:2 WORDS
SUBOPT_0x5E:
	MOVW R30,R16
	LDD  R26,Y+10
	LDD  R27,Y+10+1
	ADD  R30,R26
	ADC  R31,R27
	ST   -Y,R31
	ST   -Y,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:2 WORDS
SUBOPT_0x5F:
	MOVW R30,R18
	LDD  R26,Y+10
	LDD  R27,Y+10+1
	ADD  R26,R30
	ADC  R27,R31
	JMP  _fb_setpixel_G000

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:2 WORDS
SUBOPT_0x60:
	MOVW R30,R18
	LDD  R26,Y+10
	LDD  R27,Y+10+1
	ADD  R30,R26
	ADC  R31,R27
	ST   -Y,R31
	ST   -Y,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:4 WORDS
SUBOPT_0x61:
	MOVW R30,R16
	LDD  R26,Y+10
	LDD  R27,Y+10+1
	ADD  R26,R30
	ADC  R27,R31
	CALL _fb_setpixel_G000
	LDD  R30,Y+10
	LDD  R31,Y+10+1
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x62:
	ST   -Y,R31
	ST   -Y,R30
	LDD  R26,Y+10
	LDD  R27,Y+10+1
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x63:
	ST   -Y,R27
	ST   -Y,R26
	ST   -Y,R17
	ST   -Y,R16
	LDD  R26,Y+2
	LDD  R27,Y+2+1
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x64:
	RCALL SUBOPT_0x11
	JMP  _cos

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:4 WORDS
SUBOPT_0x65:
	__GETD2N 0x3F000000
	CALL __ADDF12
	CALL __CFD1
	MOVW R26,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x66:
	__GETD2N 0x41800000
	CALL __MULF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 6 TIMES, CODE SIZE REDUCTION:27 WORDS
SUBOPT_0x67:
	__GETD2N 0x3F000000
	CALL __ADDF12
	CALL __CFD1
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:11 WORDS
SUBOPT_0x68:
	CLR  R22
	CLR  R23
	LDI  R26,LOW(47)
	LDI  R27,HIGH(47)
	SUB  R26,R30
	SBC  R27,R31
	STD  Y+6,R26
	STD  Y+6+1,R27
	LDD  R30,Y+8
	LDD  R31,Y+8+1
	ST   -Y,R31
	ST   -Y,R30
	LDD  R26,Y+8
	LDD  R27,Y+8+1
	JMP  _fb_setpixel_G000

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x69:
	__GETD2N 0x41A00000
	CALL __MULF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 5 TIMES, CODE SIZE REDUCTION:13 WORDS
SUBOPT_0x6A:
	LDD  R30,Y+8
	LDI  R26,LOW(20)
	MUL  R30,R26
	MOVW R30,R0
	SUBI R30,LOW(-_MAPS*2)
	SBCI R31,HIGH(-_MAPS*2)
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x6B:
	CALL __GETW1PF
	MOVW R22,R30
	MOVW R30,R26
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:5 WORDS
SUBOPT_0x6C:
	CALL __GETW1PF
	MOVW R26,R22
	ADD  R26,R30
	ADC  R27,R31
	SBIW R26,1
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:2 WORDS
SUBOPT_0x6D:
	CALL _phys_to_glcd_y_G000
	MOVW R20,R30
	ST   -Y,R17
	ST   -Y,R16
	ST   -Y,R21
	ST   -Y,R20
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 7 TIMES, CODE SIZE REDUCTION:21 WORDS
SUBOPT_0x6E:
	LDD  R30,Y+14
	LDI  R26,LOW(20)
	MUL  R30,R26
	MOVW R30,R0
	SUBI R30,LOW(-_MAPS*2)
	SBCI R31,HIGH(-_MAPS*2)
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x6F:
	LDD  R26,Y+18
	LDD  R27,Y+18+1
	JMP  _fb_line_G000

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x70:
	LDD  R26,Y+10
	LDD  R27,Y+10+1
	CP   R26,R30
	CPC  R27,R31
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x71:
	MOVW R30,R20
	LDD  R26,Y+12
	LDD  R27,Y+12+1
	ADD  R26,R30
	ADC  R27,R31
	SBIW R26,1
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x72:
	CLR  R31
	CLR  R22
	CLR  R23
	CALL __PUTPARD1
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x73:
	LDI  R30,LOW(_lcd_buf2)
	LDI  R31,HIGH(_lcd_buf2)
	ST   -Y,R31
	ST   -Y,R30
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x74:
	CALL __lcd_write_data
	LDI  R26,LOW(3)
	LDI  R27,0
	JMP  _delay_ms

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:7 WORDS
SUBOPT_0x75:
	LDI  R26,LOW(48)
	CALL __lcd_write_nibble_G100
	__DELAY_USW 200
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 8 TIMES, CODE SIZE REDUCTION:11 WORDS
SUBOPT_0x76:
	__GETD2S 5
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x77:
	__PUTD1S 5
	RJMP SUBOPT_0x76

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x78:
	CALL __SUBF12
	__PUTD1S 5
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x79:
	__GETD2S 1
	CALL __MULF12
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 5 TIMES, CODE SIZE REDUCTION:13 WORDS
SUBOPT_0x7A:
	ST   -Y,R18
	LDD  R26,Y+13
	LDD  R27,Y+13+1
	LDD  R30,Y+15
	LDD  R31,Y+15+1
	ICALL
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 5 TIMES, CODE SIZE REDUCTION:9 WORDS
SUBOPT_0x7B:
	LDD  R30,Y+16
	LDD  R31,Y+16+1
	SBIW R30,4
	STD  Y+16,R30
	STD  Y+16+1,R31
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 3 TIMES, CODE SIZE REDUCTION:3 WORDS
SUBOPT_0x7C:
	LDD  R26,Y+13
	LDD  R27,Y+13+1
	LDD  R30,Y+15
	LDD  R31,Y+15+1
	ICALL
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:2 WORDS
SUBOPT_0x7D:
	LDD  R26,Y+16
	LDD  R27,Y+16+1
	ADIW R26,4
	CALL __GETW1P
	RJMP SUBOPT_0x5C

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:2 WORDS
SUBOPT_0x7E:
	LDD  R26,Y+16
	LDD  R27,Y+16+1
	ADIW R26,4
	CALL __GETW1P
	STD  Y+10,R30
	STD  Y+10+1,R31
	RET

;OPTIMIZER ADDED SUBROUTINE, CALLED 2 TIMES, CODE SIZE REDUCTION:1 WORDS
SUBOPT_0x7F:
	MOVW R26,R28
	ADIW R26,12
	CALL __ADDW2R15
	CALL __GETW1P
	RET


	.CSEG
_delay_ms:
	adiw r26,0
	breq __delay_ms1
__delay_ms0:
	__DELAY_USW 0x7D0
	wdr
	sbiw r26,1
	brne __delay_ms0
__delay_ms1:
	ret

__ANEGF1:
	SBIW R30,0
	SBCI R22,0
	SBCI R23,0
	BREQ __ANEGF10
	SUBI R23,0x80
__ANEGF10:
	RET

__ROUND_REPACK:
	TST  R21
	BRPL __REPACK
	CPI  R21,0x80
	BRNE __ROUND_REPACK0
	SBRS R30,0
	RJMP __REPACK
__ROUND_REPACK0:
	ADIW R30,1
	ADC  R22,R25
	ADC  R23,R25
	BRVS __REPACK1

__REPACK:
	LDI  R21,0x80
	EOR  R21,R23
	BRNE __REPACK0
	PUSH R21
	RJMP __ZERORES
__REPACK0:
	CPI  R21,0xFF
	BREQ __REPACK1
	LSL  R22
	LSL  R0
	ROR  R21
	ROR  R22
	MOV  R23,R21
	RET
__REPACK1:
	PUSH R21
	TST  R0
	BRMI __REPACK2
	RJMP __MAXRES
__REPACK2:
	RJMP __MINRES

__UNPACK:
	LDI  R21,0x80
	MOV  R1,R25
	AND  R1,R21
	LSL  R24
	ROL  R25
	EOR  R25,R21
	LSL  R21
	ROR  R24

__UNPACK1:
	LDI  R21,0x80
	MOV  R0,R23
	AND  R0,R21
	LSL  R22
	ROL  R23
	EOR  R23,R21
	LSL  R21
	ROR  R22
	RET

__CFD1U:
	SET
	RJMP __CFD1U0
__CFD1:
	CLT
__CFD1U0:
	PUSH R21
	RCALL __UNPACK1
	CPI  R23,0x80
	BRLO __CFD10
	CPI  R23,0xFF
	BRCC __CFD10
	RJMP __ZERORES
__CFD10:
	LDI  R21,22
	SUB  R21,R23
	BRPL __CFD11
	NEG  R21
	CPI  R21,8
	BRTC __CFD19
	CPI  R21,9
__CFD19:
	BRLO __CFD17
	SER  R30
	SER  R31
	SER  R22
	LDI  R23,0x7F
	BLD  R23,7
	RJMP __CFD15
__CFD17:
	CLR  R23
	TST  R21
	BREQ __CFD15
__CFD18:
	LSL  R30
	ROL  R31
	ROL  R22
	ROL  R23
	DEC  R21
	BRNE __CFD18
	RJMP __CFD15
__CFD11:
	CLR  R23
__CFD12:
	CPI  R21,8
	BRLO __CFD13
	MOV  R30,R31
	MOV  R31,R22
	MOV  R22,R23
	SUBI R21,8
	RJMP __CFD12
__CFD13:
	TST  R21
	BREQ __CFD15
__CFD14:
	LSR  R23
	ROR  R22
	ROR  R31
	ROR  R30
	DEC  R21
	BRNE __CFD14
__CFD15:
	TST  R0
	BRPL __CFD16
	RCALL __ANEGD1
__CFD16:
	POP  R21
	RET

__CDF1U:
	SET
	RJMP __CDF1U0
__CDF1:
	CLT
__CDF1U0:
	SBIW R30,0
	SBCI R22,0
	SBCI R23,0
	BREQ __CDF10
	CLR  R0
	BRTS __CDF11
	TST  R23
	BRPL __CDF11
	COM  R0
	RCALL __ANEGD1
__CDF11:
	MOV  R1,R23
	LDI  R23,30
	TST  R1
__CDF12:
	BRMI __CDF13
	DEC  R23
	LSL  R30
	ROL  R31
	ROL  R22
	ROL  R1
	RJMP __CDF12
__CDF13:
	MOV  R30,R31
	MOV  R31,R22
	MOV  R22,R1
	PUSH R21
	RCALL __REPACK
	POP  R21
__CDF10:
	RET

__SWAPACC:
	PUSH R20
	MOVW R20,R30
	MOVW R30,R26
	MOVW R26,R20
	MOVW R20,R22
	MOVW R22,R24
	MOVW R24,R20
	MOV  R20,R0
	MOV  R0,R1
	MOV  R1,R20
	POP  R20
	RET

__UADD12:
	ADD  R30,R26
	ADC  R31,R27
	ADC  R22,R24
	RET

__NEGMAN1:
	COM  R30
	COM  R31
	COM  R22
	SUBI R30,-1
	SBCI R31,-1
	SBCI R22,-1
	RET

__SUBF12:
	PUSH R21
	RCALL __UNPACK
	CPI  R25,0x80
	BREQ __ADDF129
	LDI  R21,0x80
	EOR  R1,R21

	RJMP __ADDF120

__ADDF12:
	PUSH R21
	RCALL __UNPACK
	CPI  R25,0x80
	BREQ __ADDF129

__ADDF120:
	CPI  R23,0x80
	BREQ __ADDF128
__ADDF121:
	MOV  R21,R23
	SUB  R21,R25
	BRVS __ADDF1211
	BRPL __ADDF122
	RCALL __SWAPACC
	RJMP __ADDF121
__ADDF122:
	CPI  R21,24
	BRLO __ADDF123
	CLR  R26
	CLR  R27
	CLR  R24
__ADDF123:
	CPI  R21,8
	BRLO __ADDF124
	MOV  R26,R27
	MOV  R27,R24
	CLR  R24
	SUBI R21,8
	RJMP __ADDF123
__ADDF124:
	TST  R21
	BREQ __ADDF126
__ADDF125:
	LSR  R24
	ROR  R27
	ROR  R26
	DEC  R21
	BRNE __ADDF125
__ADDF126:
	MOV  R21,R0
	EOR  R21,R1
	BRMI __ADDF127
	RCALL __UADD12
	BRCC __ADDF129
	ROR  R22
	ROR  R31
	ROR  R30
	INC  R23
	BRVC __ADDF129
	RJMP __MAXRES
__ADDF128:
	RCALL __SWAPACC
__ADDF129:
	RCALL __REPACK
	POP  R21
	RET
__ADDF1211:
	BRCC __ADDF128
	RJMP __ADDF129
__ADDF127:
	SUB  R30,R26
	SBC  R31,R27
	SBC  R22,R24
	BREQ __ZERORES
	BRCC __ADDF1210
	COM  R0
	RCALL __NEGMAN1
__ADDF1210:
	TST  R22
	BRMI __ADDF129
	LSL  R30
	ROL  R31
	ROL  R22
	DEC  R23
	BRVC __ADDF1210

__ZERORES:
	CLR  R30
	CLR  R31
	CLR  R22
	CLR  R23
	POP  R21
	RET

__MINRES:
	SER  R30
	SER  R31
	LDI  R22,0x7F
	SER  R23
	POP  R21
	RET

__MAXRES:
	SER  R30
	SER  R31
	LDI  R22,0x7F
	LDI  R23,0x7F
	POP  R21
	RET

__MULF12:
	PUSH R21
	RCALL __UNPACK
	CPI  R23,0x80
	BREQ __ZERORES
	CPI  R25,0x80
	BREQ __ZERORES
	EOR  R0,R1
	SEC
	ADC  R23,R25
	BRVC __MULF124
	BRLT __ZERORES
__MULF125:
	TST  R0
	BRMI __MINRES
	RJMP __MAXRES
__MULF124:
	PUSH R0
	PUSH R17
	PUSH R18
	PUSH R19
	PUSH R20
	CLR  R17
	CLR  R18
	CLR  R25
	MUL  R22,R24
	MOVW R20,R0
	MUL  R24,R31
	MOV  R19,R0
	ADD  R20,R1
	ADC  R21,R25
	MUL  R22,R27
	ADD  R19,R0
	ADC  R20,R1
	ADC  R21,R25
	MUL  R24,R30
	RCALL __MULF126
	MUL  R27,R31
	RCALL __MULF126
	MUL  R22,R26
	RCALL __MULF126
	MUL  R27,R30
	RCALL __MULF127
	MUL  R26,R31
	RCALL __MULF127
	MUL  R26,R30
	ADD  R17,R1
	ADC  R18,R25
	ADC  R19,R25
	ADC  R20,R25
	ADC  R21,R25
	MOV  R30,R19
	MOV  R31,R20
	MOV  R22,R21
	MOV  R21,R18
	POP  R20
	POP  R19
	POP  R18
	POP  R17
	POP  R0
	TST  R22
	BRMI __MULF122
	LSL  R21
	ROL  R30
	ROL  R31
	ROL  R22
	RJMP __MULF123
__MULF122:
	INC  R23
	BRVS __MULF125
__MULF123:
	RCALL __ROUND_REPACK
	POP  R21
	RET

__MULF127:
	ADD  R17,R0
	ADC  R18,R1
	ADC  R19,R25
	RJMP __MULF128
__MULF126:
	ADD  R18,R0
	ADC  R19,R1
__MULF128:
	ADC  R20,R25
	ADC  R21,R25
	RET

__DIVF21:
	PUSH R21
	RCALL __UNPACK
	CPI  R23,0x80
	BRNE __DIVF210
	TST  R1
__DIVF211:
	BRPL __DIVF219
	RJMP __MINRES
__DIVF219:
	RJMP __MAXRES
__DIVF210:
	CPI  R25,0x80
	BRNE __DIVF218
__DIVF217:
	RJMP __ZERORES
__DIVF218:
	EOR  R0,R1
	SEC
	SBC  R25,R23
	BRVC __DIVF216
	BRLT __DIVF217
	TST  R0
	RJMP __DIVF211
__DIVF216:
	MOV  R23,R25
	PUSH R17
	PUSH R18
	PUSH R19
	PUSH R20
	CLR  R1
	CLR  R17
	CLR  R18
	CLR  R19
	CLR  R20
	CLR  R21
	LDI  R25,32
__DIVF212:
	CP   R26,R30
	CPC  R27,R31
	CPC  R24,R22
	CPC  R20,R17
	BRLO __DIVF213
	SUB  R26,R30
	SBC  R27,R31
	SBC  R24,R22
	SBC  R20,R17
	SEC
	RJMP __DIVF214
__DIVF213:
	CLC
__DIVF214:
	ROL  R21
	ROL  R18
	ROL  R19
	ROL  R1
	ROL  R26
	ROL  R27
	ROL  R24
	ROL  R20
	DEC  R25
	BRNE __DIVF212
	MOVW R30,R18
	MOV  R22,R1
	POP  R20
	POP  R19
	POP  R18
	POP  R17
	TST  R22
	BRMI __DIVF215
	LSL  R21
	ROL  R30
	ROL  R31
	ROL  R22
	DEC  R23
	BRVS __DIVF217
__DIVF215:
	RCALL __ROUND_REPACK
	POP  R21
	RET

__CMPF12:
	TST  R25
	BRMI __CMPF120
	TST  R23
	BRMI __CMPF121
	CP   R25,R23
	BRLO __CMPF122
	BRNE __CMPF121
	CP   R26,R30
	CPC  R27,R31
	CPC  R24,R22
	BRLO __CMPF122
	BREQ __CMPF123
__CMPF121:
	CLZ
	CLC
	RET
__CMPF122:
	CLZ
	SEC
	RET
__CMPF123:
	SEZ
	CLC
	RET
__CMPF120:
	TST  R23
	BRPL __CMPF122
	CP   R25,R23
	BRLO __CMPF121
	BRNE __CMPF122
	CP   R30,R26
	CPC  R31,R27
	CPC  R22,R24
	BRLO __CMPF122
	BREQ __CMPF123
	RJMP __CMPF121

__ADDW2R15:
	CLR  R0
	ADD  R26,R15
	ADC  R27,R0
	RET

__ADDD12:
	ADD  R30,R26
	ADC  R31,R27
	ADC  R22,R24
	ADC  R23,R25
	RET

__ADDD21:
	ADD  R26,R30
	ADC  R27,R31
	ADC  R24,R22
	ADC  R25,R23
	RET

__SUBD12:
	SUB  R30,R26
	SBC  R31,R27
	SBC  R22,R24
	SBC  R23,R25
	RET

__ANEGW1:
	NEG  R31
	NEG  R30
	SBCI R31,0
	RET

__ANEGD1:
	COM  R31
	COM  R22
	COM  R23
	NEG  R30
	SBCI R31,-1
	SBCI R22,-1
	SBCI R23,-1
	RET

__LSLB12:
	TST  R30
	MOV  R0,R30
	MOV  R30,R26
	BREQ __LSLB12R
__LSLB12L:
	LSL  R30
	DEC  R0
	BRNE __LSLB12L
__LSLB12R:
	RET

__LSLW12:
	TST  R30
	MOV  R0,R30
	MOVW R30,R26
	BREQ __LSLW12R
__LSLW12L:
	LSL  R30
	ROL  R31
	DEC  R0
	BRNE __LSLW12L
__LSLW12R:
	RET

__LSLW2:
	LSL  R30
	ROL  R31
	LSL  R30
	ROL  R31
	RET

__ASRW3:
	ASR  R31
	ROR  R30
__ASRW2:
	ASR  R31
	ROR  R30
	ASR  R31
	ROR  R30
	RET

__CWD1:
	MOV  R22,R31
	ADD  R22,R22
	SBC  R22,R22
	MOV  R23,R22
	RET

__CWD2:
	MOV  R24,R27
	ADD  R24,R24
	SBC  R24,R24
	MOV  R25,R24
	RET

__EQB12:
	CP   R30,R26
	LDI  R30,1
	BREQ __EQB12T
	CLR  R30
__EQB12T:
	RET

__LNEGB1:
	TST  R30
	LDI  R30,1
	BREQ __LNEGB1F
	CLR  R30
__LNEGB1F:
	RET

__MULW12U:
	MUL  R31,R26
	MOV  R31,R0
	MUL  R30,R27
	ADD  R31,R0
	MUL  R30,R26
	MOV  R30,R0
	ADD  R31,R1
	RET

__MULW12:
	RCALL __CHKSIGNW
	RCALL __MULW12U
	BRTC __MULW121
	RCALL __ANEGW1
__MULW121:
	RET

__DIVW21U:
	CLR  R0
	CLR  R1
	LDI  R25,16
__DIVW21U1:
	LSL  R26
	ROL  R27
	ROL  R0
	ROL  R1
	SUB  R0,R30
	SBC  R1,R31
	BRCC __DIVW21U2
	ADD  R0,R30
	ADC  R1,R31
	RJMP __DIVW21U3
__DIVW21U2:
	SBR  R26,1
__DIVW21U3:
	DEC  R25
	BRNE __DIVW21U1
	MOVW R30,R26
	MOVW R26,R0
	RET

__DIVW21:
	RCALL __CHKSIGNW
	RCALL __DIVW21U
	BRTC __DIVW211
	RCALL __ANEGW1
__DIVW211:
	RET

__MODW21:
	CLT
	SBRS R27,7
	RJMP __MODW211
	COM  R26
	COM  R27
	ADIW R26,1
	SET
__MODW211:
	SBRC R31,7
	RCALL __ANEGW1
	RCALL __DIVW21U
	MOVW R30,R26
	BRTC __MODW212
	RCALL __ANEGW1
__MODW212:
	RET

__CHKSIGNW:
	CLT
	SBRS R31,7
	RJMP __CHKSW1
	RCALL __ANEGW1
	SET
__CHKSW1:
	SBRS R27,7
	RJMP __CHKSW2
	COM  R26
	COM  R27
	ADIW R26,1
	BLD  R0,0
	INC  R0
	BST  R0,0
__CHKSW2:
	RET

__GETW1P:
	LD   R30,X+
	LD   R31,X
	SBIW R26,1
	RET

__GETD1P:
	LD   R30,X+
	LD   R31,X+
	LD   R22,X+
	LD   R23,X
	SBIW R26,3
	RET

__PUTDP1:
	ST   X+,R30
	ST   X+,R31
	ST   X+,R22
	ST   X,R23
	RET

__GETW1PF:
	LPM  R0,Z+
	LPM  R31,Z
	MOV  R30,R0
	RET

__GETD1PF:
	LPM  R0,Z+
	LPM  R1,Z+
	LPM  R22,Z+
	LPM  R23,Z
	MOVW R30,R0
	RET

__GETW2PF:
	LPM  R26,Z+
	LPM  R27,Z
	RET

__GETD1S0:
	LD   R30,Y
	LDD  R31,Y+1
	LDD  R22,Y+2
	LDD  R23,Y+3
	RET

__GETD2S0:
	LD   R26,Y
	LDD  R27,Y+1
	LDD  R24,Y+2
	LDD  R25,Y+3
	RET

__PUTD1S0:
	ST   Y,R30
	STD  Y+1,R31
	STD  Y+2,R22
	STD  Y+3,R23
	RET

__PUTPARD1:
	ST   -Y,R23
	ST   -Y,R22
	ST   -Y,R31
	ST   -Y,R30
	RET

__PUTPARD2:
	ST   -Y,R25
	ST   -Y,R24
	ST   -Y,R27
	ST   -Y,R26
	RET

__CDF2U:
	SET
	RJMP __CDF2U0
__CDF2:
	CLT
__CDF2U0:
	RCALL __SWAPD12
	RCALL __CDF1U0

__SWAPD12:
	MOV  R1,R24
	MOV  R24,R22
	MOV  R22,R1
	MOV  R1,R25
	MOV  R25,R23
	MOV  R23,R1

__SWAPW12:
	MOV  R1,R27
	MOV  R27,R31
	MOV  R31,R1

__SWAPB12:
	MOV  R1,R26
	MOV  R26,R30
	MOV  R30,R1
	RET

__CPW02:
	CLR  R0
	CP   R0,R26
	CPC  R0,R27
	RET

__SAVELOCR6:
	ST   -Y,R21
__SAVELOCR5:
	ST   -Y,R20
__SAVELOCR4:
	ST   -Y,R19
__SAVELOCR3:
	ST   -Y,R18
__SAVELOCR2:
	ST   -Y,R17
	ST   -Y,R16
	RET

__LOADLOCR6:
	LDD  R21,Y+5
__LOADLOCR5:
	LDD  R20,Y+4
__LOADLOCR4:
	LDD  R19,Y+3
__LOADLOCR3:
	LDD  R18,Y+2
__LOADLOCR2:
	LDD  R17,Y+1
	LD   R16,Y
	RET

;END OF CODE MARKER
__END_OF_CODE:
