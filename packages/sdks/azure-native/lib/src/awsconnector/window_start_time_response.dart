// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of WindowStartTime
class const WindowStartTimeResponse({
  /// &lt;p&gt;The start hour of the window in Coordinated Universal Time (UTC), using 24-hour time. For example, &lt;code&gt;17&lt;/code&gt; refers to 5:00 P.M. UTC.&lt;/p&gt;
  final pulumi.Input<double?>? hours,

  /// &lt;p&gt;The start minute of the window, in UTC.&lt;/p&gt;
  final pulumi.Input<double?>? minutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hours': ?hours, 'minutes': ?minutes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hours: pulumi.decodeOptionalInput(map['hours'], pulumi.decodeNumber),
      minutes: pulumi.decodeOptionalInput(map['minutes'], pulumi.decodeNumber),
    );
  }
}
