RSVG_CONVERT = rsvg-convert
RM = rm -f
INSTALL = install

WIDTH = 1920
HEIGHT = 1080

HXS_DEFAULT = src/hxs-default.svg
HXS_DEFAULT_TARGET = src/hxs-default-$(WIDTH)x$(HEIGHT).png

DESTDIR =
prefix = /usr/local
datarootdir = $(prefix)/share
backgroundsdir = $(datarootdir)/backgrounds

all: $(HXS_DEFAULT_TARGET)

clean:
	$(RM) $(HXS_DEFAULT_TARGET)

install: $(HXS_DEFAULT_TARGET)
	$(INSTALL) -d "$(DESTDIR)$(backgroundsdir)/hxs"

	$(INSTALL) -m644 $(HXS_DEFAULT_TARGET) "$(DESTDIR)$(backgroundsdir)/hxs/hxs-default-$(WIDTH)x$(HEIGHT).png"

dist:
	sh ./scripts/mkdist.sh

$(HXS_DEFAULT_TARGET): $(HXS_DEFAULT)
	$(RSVG_CONVERT) -w $(WIDTH) -h $(HEIGHT) $(HXS_DEFAULT) -o $(HXS_DEFAULT_TARGET)
