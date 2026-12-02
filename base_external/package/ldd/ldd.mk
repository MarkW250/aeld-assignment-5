
##############################################################
#
# LDD
#
##############################################################

LDD_VERSION = '98d7c8d1f7aac82bf89c340a7b39a11508046a3f'
# Note: Be sure to reference the *ssh* repository URL here (not https) to work properly
# with ssh keys and the automated build/test system.
# Your site should start with git@github.com:
LDD_SITE = 'git@github.com:MarkW250/aeld-assignment-7.git'
LDD_SITE_METHOD = git
LDD_GIT_SUBMODULES = YES

# The kernel-module infrastructure builds each of these subdirectories against
# the Buildroot kernel (make -C $(LINUX_DIR) M=$(@D)/<subdir> modules) and
# installs the resulting .ko files to /lib/modules/<kernel-version>/extra,
# so no custom BUILD/INSTALL commands are needed for the modules.
LDD_MODULE_SUBDIRS = misc-modules scull

$(eval $(kernel-module))
$(eval $(generic-package))
