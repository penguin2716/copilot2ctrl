obj-m += copilot2ctrl.o

PWD := $(CURDIR)
KDIR ?= /lib/modules/$(shell uname -r)/build
MDIR ?= /lib/modules/$(shell uname -r)/extra
CDIR ?= /etc/modules-load.d

.PHONY = all clean install uninstall

all: copilot2ctrl.ko

copilot2ctrl.ko: copilot2ctrl.c
	 $(MAKE) -C $(KDIR) M=$(PWD) modules

clean:
	 $(MAKE) -C $(KDIR) M=$(PWD) clean

install: copilot2ctrl.ko
	install -d $(MDIR)
	install -m 644 copilot2ctrl.ko $(MDIR)
	depmod -a
	install -d $(CDIR)
	install -m 644 copilot2ctrl.conf $(CDIR)

uninstall:
	-modprobe -r copilot2ctrl
	rm -f $(MDIR)/copilot2ctrl.ko
	rm -f $(CDIR)/copilot2ctrl.conf
	depmod -a
	-rmdir --ignore-fail-on-non-empty $(MDIR)
