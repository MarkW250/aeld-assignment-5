
##############################################################
#
# AESD_CHAR
#
##############################################################

AESD_CHAR_VERSION = '53a185fa8d8becc974568e0e963808a32a1b7e23'
# Note: Be sure to reference the *ssh* repository URL here (not https) to work properly
# with ssh keys and the automated build/test system.
# Your site should start with git@github.com:
AESD_CHAR_SITE = 'git@github.com:MarkW250/aeld-assignment-3.git'
AESD_CHAR_SITE_METHOD = git
AESD_CHAR_GIT_SUBMODULES = YES

# The kernel-module infrastructure builds each of these subdirectories against
# the Buildroot kernel (make -C $(LINUX_DIR) M=$(@D)/<subdir> modules) and
# installs the resulting .ko files to /lib/modules/<kernel-version>/extra,
# so no custom BUILD/INSTALL commands are needed for the modules.
AESD_CHAR_MODULE_SUBDIRS = aesd-char-driver

$(eval $(kernel-module))
$(eval $(generic-package))
