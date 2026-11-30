obj-m = xpad.o

KVERSION = $(shell uname -r)
all:
	make -C /lib/modules/$(KVERSION)/build V=1 M=$(PWD) modules
clean:
	test ! -d /lib/modules/$(KVERSION) || make -C /lib/modules/$(KVERSION)/build V=1 M=$(PWD) clean
modules_install: all
	$(MAKE) -C /lib/modules/$(KVERSION)/build M=$(CURDIR) INSTALL_MOD_DIR=updates modules_install
