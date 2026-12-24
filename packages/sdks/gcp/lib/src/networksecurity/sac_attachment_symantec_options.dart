// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SacAttachmentSymantecOptions({
  /// Name to be used when creating a location on the customer's behalf in Symantec's Location API. Not to be confused with Google Cloud locations.
  final pulumi.Input<String?>? symantecLocationName,

  /// Symantec data center identifier that this attachment will connect to.
  final pulumi.Input<String?>? symantecSite,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'symantecLocationName': ?symantecLocationName,
      'symantecSite': ?symantecSite,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      symantecLocationName: pulumi.decodeOptionalInput(
        map['symantecLocationName'],
        pulumi.decodeString,
      ),
      symantecSite: pulumi.decodeOptionalInput(
        map['symantecSite'],
        pulumi.decodeString,
      ),
    );
  }
}
