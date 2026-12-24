// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents Site Related Details.
class const SiteDetailsResponse({
  /// Unique Id, Identifying A Site.
  required final pulumi.Input<String> siteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'siteId': siteId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString));
  }
}
