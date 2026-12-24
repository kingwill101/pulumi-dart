// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEndpointClientLoginBannerOption({
  required final pulumi.Input<String> bannerText,
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bannerText': bannerText, 'enabled': enabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bannerText: pulumi.decodeInput(map['bannerText'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
