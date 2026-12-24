// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustCasbIntegrationAuthorizationLink({
  required final pulumi.Input<Map<String, String>> components,
  required final pulumi.Input<String> link,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'components': components, 'link': link};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      components: pulumi.decodeInput(
        map['components'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      link: pulumi.decodeInput(map['link'], pulumi.decodeString),
    );
  }
}
