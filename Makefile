.PHONY: enable-maintenance disable-maintenance

enable-maintenance:
	chmod +x maintenance/enable-maintenance.sh
	./maintenance/enable-maintenance.sh

disable-maintenance:
	chmod +x maintenance/disable-maintenance.sh
	./maintenance/disable-maintenance.sh
