# This file is part of harbour-dashboard
# SPDX-License-Identifier: GPL-3.0-or-later
# SPDX-FileCopyrightText: 2019-2024 Mirian Margiani
# SPDX-FileCopyrightText: 2026 Smooth-E

# Application name defined in TARGET has a corresponding QML filename.
# If name defined in TARGET is changed, the following needs to be done
# to match new name:
#   - corresponding QML filename must be changed
#   - desktop icon filename must be changed
#   - desktop filename must be changed
#   - icon definition filename in desktop file must be changed
#   - translation filenames have to be changed

# The name of your application
TARGET = moe.smoothie.dashboard

CONFIG += auroraapp

SOURCES += src/main.cpp

DISTFILES += \
    qml/moe.smoothie.dashboard.qml \
    qml/pages/MainPage.qml \
    qml/pages/FatalErrorPage.qml \
    qml/pages/MaintenancePage.qml \
    qml/pages/LandingPage.qml \
    qml/pages/AboutPage.qml \
    qml/pages/NewTileDialog.qml \
    qml/components/DescriptionLabel.qml \
    qml/components/BlockingInfoPageBase.qml \
    qml/components/TileLoader.qml \
    \
    qml/tiles/base/ForecastTileBase.qml \
    qml/tiles/base/DetailsPageBase.qml \
    qml/tiles/base/SettingsDialogBase.qml \
    qml/tiles/base/MetadataBase.qml \
    qml/tiles/base/private/TileBase.qml \
    qml/tiles/base/private/TileActionButton.qml \
    qml/tiles/common/AddMoreTile.qml \
    qml/tiles/common/BrokenTile.qml \
    qml/tiles/common/private/icon-l-warning.png \
    qml/tiles/spacer/Tile.qml \
    qml/tiles/spacer/Metadata.qml \
    qml/tiles/clock/Tile.qml \
    qml/tiles/clock/Metadata.qml \
    qml/tiles/clock/Details.qml \
    qml/tiles/clock/Settings.qml \
    qml/tiles/clock/private/AnalogClock.qml \
    qml/tiles/clock/private/clock-face-num-arabic.png \
    qml/tiles/clock/private/clock-face-num-roman.png \
    qml/tiles/clock/private/clock-face-plain.png \
    qml/tiles/weather_mch/Tile.qml \
    qml/tiles/weather_mch/Metadata.qml \
    qml/tiles/weather_mch/private/weather_mch.py \
    qml/tiles/weather_yrn/Tile.qml \
    qml/tiles/weather_yrn/Metadata.qml \
    qml/tiles/day_times/Tile.qml \
    qml/tiles/day_times/Metadata.qml \
    qml/tiles/day_times/Settings.qml \
    qml/tiles/day_times/private/day_times.py \
    qml/tiles/tiles.json \
    \
    qml/py/meteo.py \
    qml/py/meteopy/util.py \
    qml/py/meteopy/providers/provider_base.py \
    qml/py/meteopy/providers/meteoswiss.py \
    qml/py/meteopy/providers/yrno.py \
    \
    images/moe.smoothie.dashboard.png \
    \
    moe.smoothie.dashboard.desktop \
    rpm/moe.smoothie.dashboard.spec \
    translations/*.ts \
    \
    qml/modules/qchart/LICENSE.md \
    qml/modules/qchart/QChart.js \
    qml/modules/qchart/QChart.qml \
    \
    qml/js/*.js \
    \
    qml/cover/CoverPage.qml \
    qml/cover/cover.png \
    qml/pages/ForecastPage.qml \
    qml/pages/OverviewPage.qml \
    qml/pages/TablePage.qml \
    qml/pages/components/*.qml \
    weather-icons/*.svg \


AURORAAPP_ICONS = 86x86 108x108 128x128 172x172

CONFIG += auroraapp_i18n

TRANSLATIONS += \
    translations/moe.smoothie.dashboard.ts \
    translations/moe.smoothie.dashboard-ru.ts \

# Note: version number is configured in yaml
DEFINES += APP_VERSION=\\\"$$VERSION\\\"
DEFINES += APP_RELEASE=\\\"$$RELEASE\\\"
include(libs/opal-cached-defines.pri)

include(libs/opal.pri)

# Vendor libraries

libdir = /usr/share/$$TARGET/lib
libexecdir = /usr/libexec/$$TARGET
cpython_version = 3.8

message(Building for architecture $$QT_ARCH)
equals(QT_ARCH, arm64) {
    vendor = vendor/aarch64
    lib_subdir = lib64
}
# qmake in Aurora Platform SDK armv7hl prefix reports QT_ARCH as just arm...
equals(QT_ARCH, arm) {
    # But cmake, which we use for building cpython, reports it as armv7l
    vendor = vendor/armv7l
    lib_subdir = lib
}
message(Selected vendor dir $$vendor)

python_bin.path = $$libexecdir
python_bin.files = $$vendor/bin/python3 \
                   $$vendor/bin/python$$cpython_version

python_lib.path = $$libdir
python_lib.files = $$vendor/lib/python$$cpython_version \
                   $$vendor/lib/lib*

pyotherside.path = $$libdir/
pyotherside.files = $$vendor/usr/$$lib_subdir/qt5

INSTALLS += python_bin python_lib pyotherside
