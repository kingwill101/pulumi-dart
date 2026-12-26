import 'package:jaspr/dom.dart';

// As your CSS styles are defined using just Dart, you can simply
// use global variables or methods for common things like colors.
const primaryColor = Color('#17202E');
const accentColor = Color('#E0245E');
const mutedColor = Color('#64748B');
const borderColor = Color('#DCE3EC');
const appBackgroundColor = Color('#EDF1F6');

// Defines the global CSS styles for this project.
//
// By using the @css annotation, these will be rendered automatically to CSS and included in your page.
@css
List<StyleRule> get styles => [
  // Special import rule to include to another css file.
  css.import('https://fonts.googleapis.com/css?family=Roboto'),
  // Each style rule takes a valid css selector and a set of styles.
  // Styles are defined using type-safe css bindings and can be freely chained and nested.
  css('html, body').styles(
    width: 100.percent,
    minHeight: 100.vh,
    padding: .zero,
    margin: .zero,
    fontFamily: const .list([FontFamily('Roboto'), FontFamilies.sansSerif]),
    backgroundColor: appBackgroundColor,
    color: primaryColor,
  ),
  css('h1').styles(
    margin: .unset,
    fontSize: 2.5.rem,
    fontWeight: .w900,
  ),
];
