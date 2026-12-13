################################################################################
# jeux_du_plus_moins
################################################################################

JEUX_DU_PLUS_MOINS_VERSION = 1.0
JEUX_DU_PLUS_MOINS_SITE = /home/douadi/Linux_Embarquee/TP/TP1
JEUX_DU_PLUS_MOINS_SITE_METHOD = file

define JEUX_DU_PLUS_MOINS_BUILD_CMDS
	$(TARGET_CC) $(TARGET_CFLAGS) $(TARGET_LDFLAGS) $(@D)/*.c -o $(@D)/jeux_du_plus_moins
endef

define JEUX_DU_PLUS_MOINS_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/jeux_du_plus_moins $(TARGET_DIR)/bin/jeux_du_plus_moins
endef

$(eval $(generic-package))
