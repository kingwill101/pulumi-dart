// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of ProjectBadge
class const ProjectBadgeResponse({
  /// &lt;p&gt;Set this to true to generate a publicly accessible URL for your project's build badge.&lt;/p&gt;
  final pulumi.Input<bool?>? badgeEnabled,

  /// &lt;p&gt;The publicly-accessible URL through which you can access the build badge for your project. &lt;/p&gt;
  final pulumi.Input<String?>? badgeRequestUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'badgeEnabled': ?badgeEnabled,
      'badgeRequestUrl': ?badgeRequestUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      badgeEnabled: pulumi.decodeOptionalInput(
        map['badgeEnabled'],
        pulumi.decodeBool,
      ),
      badgeRequestUrl: pulumi.decodeOptionalInput(
        map['badgeRequestUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
