# bijisawit - simple terminal
# See LICENSE file for copyright and license details.
.POSIX:

include config.mk

SRC = bijisawit.c x.c
OBJ = $(SRC:.c=.o)

all: bijisawit

config.h:
	cp config.def.h config.h

.c.o:
	$(CC) $(BIJIFLAGS) -c $<

bijisawit.o: config.h bijisawit.h win.h
x.o: arg.h config.h bijisawit.h win.h

$(OBJ): config.h config.mk

bijisawit: $(OBJ)
	$(CC) -o $@ $(OBJ) $(BIJILDFLAGS)

clean:
	rm -f bijisawit $(OBJ) bijisawit-$(VERSION).tar.gz

dist: clean
	mkdir -p bijisawit-$(VERSION)
	cp -R FAQ LEGACY TODO LICENSE Makefile README config.mk\
		config.def.h bijisawit.info bijisawit.1 arg.h bijisawit.h win.h $(SRC)\
		bijisawit-$(VERSION)
	tar -cf - bijisawit-$(VERSION) | gzip > bijisawit-$(VERSION).tar.gz
	rm -rf bijisawit-$(VERSION)

install: bijisawit
	mkdir -p $(DESTDIR)$(PREFIX)/bin
	cp -f bijisawit $(DESTDIR)$(PREFIX)/bin
	chmod 755 $(DESTDIR)$(PREFIX)/bin/bijisawit
	mkdir -p $(DESTDIR)$(MANPREFIX)/man1
	sed "s/VERSION/$(VERSION)/g" < bijisawit.1 > $(DESTDIR)$(MANPREFIX)/man1/bijisawit.1
	chmod 644 $(DESTDIR)$(MANPREFIX)/man1/bijisawit.1
	tic -sx bijisawit.info
	@echo Please see the README file regarding the terminfo entry of bijisawit.

uninstall:
	rm -f $(DESTDIR)$(PREFIX)/bin/bijisawit
	rm -f $(DESTDIR)$(MANPREFIX)/man1/bijisawit.1

.PHONY: all clean dist install uninstall
