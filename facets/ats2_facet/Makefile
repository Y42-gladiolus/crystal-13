# ATS2 Makefile
CC = gcc
PATSCC = patscc

CFLAGS = -g -O2
ATSFLAGS = -D_GNU_SOURCE

SRCDIR = src
BUILDDIR = build

.PHONY: all clean

all: $(BUILDDIR)/hello $(BUILDDIR)/linear_file

$(BUILDDIR):
	mkdir -p $(BUILDDIR)

$(BUILDDIR)/hello: $(SRCDIR)/hello.dats | $(BUILDDIR)
	$(PATSCC) $(ATSFLAGS) -o $@ $<

$(BUILDDIR)/linear_file: $(SRCDIR)/linear_file.dats | $(BUILDDIR)
	$(PATSCC) $(ATSFLAGS) -o $@ $<

clean:
	rm -rf $(BUILDDIR)
