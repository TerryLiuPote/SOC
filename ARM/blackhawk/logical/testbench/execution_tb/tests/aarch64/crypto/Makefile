#-------------------------------------------------------------------------------
# The confidential and proprietary information contained in this file may
# only be used by a person authorised under and to the extent permitted
# by a subsisting licensing agreement from Arm Limited or its affiliates.
#
#            (C) COPYRIGHT 2020-2023 Arm Limited or its affiliates.
#                ALL RIGHTS RESERVED
#
# This entire notice must be reproduced on all copies of this file
# and copies of this file may only be made by a person if such person is
# permitted to do so under the terms of a subsisting license agreement
# from Arm Limited or its affiliates.
#
#            Release Information : BLACKHAWK-MP211-r0p1-00eac0
#
#-------------------------------------------------------------------------------

top := $(realpath $(CURDIR)/../..)
include $(top)/make.inc

asmobjs         := $(patsubst $(asmdir)/%.s,%.o,$(wildcard $(asmdir)/*.s)) \
                   $(patsubst $(boot64)/%.s,%.o,$(wildcard $(boot64)/*.s)) \
                   $(patsubst $(hook64)/%.s,%.o,$(wildcard $(hook64)/*.s))
cobjs           := $(patsubst $(srcdir)/%.c,%.o,$(wildcard $(srcdir)/*.c)) \
                   $(patsubst $(libdir)/%.c,%.o,$(wildcard $(libdir)/*.c))
ldobjs          := $(asmobjs) $(cobjs)
deps            := $(wildcard *.d)

# Find source files (the source files are not in the build target directory)
vpath %.s $(asmdir) $(boot64) $(hook64)
vpath %.c $(srcdir) $(libdir)

# Change the CPU target to include crypto for all files that need compiling
$(ldobjs): ARCH = armv8.2-a+crypto

$(asmobjs): %.o: %.s $(check)
	@$(ECHO) "$(TAG_AS_64) $(notdir $<)"
	$(AT)$(ASM64) $(ASM_OPTS_AARCH64) -I$(libdir) $(AS_DEPS) $< -o $@

$(cobjs): %.o: %.c $(check)
	@$(ECHO) "$(TAG_CC_64) $(notdir $<)"
	$(AT)$(CC64) $(CC_OPTS_AARCH64) -I$(libdir) $(CC_DEPS) $< -o $@

$(target):: $(ldobjs) $(check)
	@$(ECHO) "$(TAG_LD_64) $(notdir $@)"
	$(AT)$(CC_LD64) $(LINK_OPTS_CSRC_AARCH64) $(ldobjs) -o $@
	@$(ECHO)

chk_options: force
	$(AT)echo '$(ALL_OPTS_64)' | cmp -s - $@ || echo '$(ALL_OPTS_64)' > $@

include $(deps)

# ex: syntax=make:
