// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFunctionSourceRepository({
  /// The URL pointing to the hosted repository where the function was defined at the time of deployment.
  required final pulumi.Input<String> deployedUrl,

  /// The URL pointing to the hosted repository where the function is defined.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'deployedUrl': deployedUrl, 'url': url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployedUrl: pulumi.decodeInput(map['deployedUrl'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
