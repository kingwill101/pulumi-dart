// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPrivateLinkResourceSharedPrivateLinkResourceType({
  /// The description of the resource type that has been onboarded to private link service.
  required final pulumi.Input<String> description,

  /// The  name for the resource that has been onboarded to private link service.
  required final pulumi.Input<String> subresourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'subresourceName': subresourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      subresourceName: pulumi.decodeInput(
        map['subresourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
