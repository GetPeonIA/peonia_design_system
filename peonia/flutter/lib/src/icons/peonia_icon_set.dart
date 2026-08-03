import 'package:flutter/material.dart';

abstract class PeoniaIconSet {
  // IoT / Plant domain
  IconData get plant;
  IconData get garden;
  IconData get water;
  IconData get sensor;
  IconData get temperature;
  IconData get humidity;
  IconData get soilMoisture;
  IconData get sunlight;
  IconData get timer;
  IconData get battery;
  IconData get bluetooth;
  IconData get wifi;
  // App navigation
  IconData get home;
  IconData get settings;
  IconData get profile;
  IconData get history;
  IconData get stats;
  IconData get chart;
  IconData get photo;
  // Actions
  IconData get add;
  IconData get edit;
  IconData get delete;
  IconData get close;
  IconData get back;
  IconData get search;
  IconData get filter;
  IconData get refresh;
  IconData get share;
  IconData get favorite;
  // Status
  IconData get checkmark;
  IconData get info;
  IconData get warning;
  IconData get error;
  IconData get notification;
  IconData get help;
  IconData get logout;
}

class PeoniaMaterialIconSet implements PeoniaIconSet {
  const PeoniaMaterialIconSet();

  // IoT / Plant domain
  @override
  IconData get plant => Icons.local_florist;
  @override
  IconData get garden => Icons.yard;
  @override
  IconData get water => Icons.water_drop;
  @override
  IconData get sensor => Icons.sensors;
  @override
  IconData get temperature => Icons.thermostat;
  @override
  IconData get humidity => Icons.water;
  @override
  IconData get soilMoisture => Icons.grass;
  @override
  IconData get sunlight => Icons.wb_sunny;
  @override
  IconData get timer => Icons.timer;
  @override
  IconData get battery => Icons.battery_std;
  @override
  IconData get bluetooth => Icons.bluetooth;
  @override
  IconData get wifi => Icons.wifi;

  // App navigation
  @override
  IconData get home => Icons.home;
  @override
  IconData get settings => Icons.settings;
  @override
  IconData get profile => Icons.person;
  @override
  IconData get history => Icons.history;
  @override
  IconData get stats => Icons.bar_chart;
  @override
  IconData get chart => Icons.show_chart;
  @override
  IconData get photo => Icons.photo;

  // Actions
  @override
  IconData get add => Icons.add;
  @override
  IconData get edit => Icons.edit;
  @override
  IconData get delete => Icons.delete;
  @override
  IconData get close => Icons.close;
  @override
  IconData get back => Icons.arrow_back;
  @override
  IconData get search => Icons.search;
  @override
  IconData get filter => Icons.filter_list;
  @override
  IconData get refresh => Icons.refresh;
  @override
  IconData get share => Icons.share;
  @override
  IconData get favorite => Icons.favorite;

  // Status
  @override
  IconData get checkmark => Icons.check;
  @override
  IconData get info => Icons.info_outline;
  @override
  IconData get warning => Icons.warning_amber;
  @override
  IconData get error => Icons.error_outline;
  @override
  IconData get notification => Icons.notifications;
  @override
  IconData get help => Icons.help_outline;
  @override
  IconData get logout => Icons.logout;
}

/// Default singleton — use this throughout the app unless you need
/// a custom icon set (e.g. for a themed sub-brand or testing).
const kPeoniaIcons = PeoniaMaterialIconSet();
