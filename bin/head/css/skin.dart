import 'package:blogger_theme/blogger_theme.dart';
import 'variables.dart';

// There Should be no css as we are Using amp and making condition as false as there output variables are not being rendereed there in browser

final styleCSS = BIf(
  cond: false.toString(),
  children: [BSkin("", variables: skinVariable)],
);
