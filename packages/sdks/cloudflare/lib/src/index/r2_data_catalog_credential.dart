// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const R2DataCatalogCredential({
  /// Provides the Cloudflare API token for accessing R2.
  required final pulumi.Input<String> token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'token': token};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(token: pulumi.decodeInput(map['token'], pulumi.decodeString));
  }
}
