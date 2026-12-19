# qmake template file for TPX4100_01_A

INSTALLS += target

config.files  += \
    config/Crosstable.csv \
    config/hmi.ini \
    config/hmi.qss \
    config/system.ini \
    config/splash.png  \
    config/TP4043.qss \
    config/TP4070.qss \
    config/TPLC400.qss \
    config/TPX4100.qss \
    config/TPX4120.qss \
    config/TPX4150.qss \
    config/TPX4190.qss

config.path = /local/root/config

customtrend.files =  config/trend1.csv config/trend_Wall.csv config/trend_W-M.csv config/trend_W-F.csv config/trend_W01.csv config/trend_W02.csv config/trend_W03.csv config/trend_W04.csv config/trend_W05.csv config/trend_W06.csv config/trend_W07.csv config/trend_W08.csv config/trend_W09.csv config/trend_W10.csv config/trend_Tall.csv config/trend_T1.csv config/trend_T2.csv config/trend_T3.csv config/trend_T4.csv config/trend_T4puffer.csv config/trend_T5.csv config/trend_T6.csv config/trend_H1.csv config/trend_H2.csv config/trend_H3.csv config/trend_H4.csv config/trend_H5.csv config/trend_H6.csv
customtrend.path = /local/data/customtrend

INSTALLS += config customtrend

# language
OTHER_FILES +=     languages_it.ts     languages_en.ts

include(./common.pri)

TYPE = "TPX4120_01_A"
FAMILY = "TPX4120"

# display Orientation
ORIENTATION = Horizontal

equals(ORIENTATION, "Horizontal") {
    DEFINES += ROTATION=0
    DEFINES += WIDTH=1280
    DEFINES += HEIGHT=800
}
equals(ORIENTATION, "Vertical") {
    DEFINES += ROTATION=90
    DEFINES += WIDTH=800
    DEFINES += HEIGHT=1280
}
