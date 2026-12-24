// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAppSpecIngressRuleComponent({
  /// The name of the component.
  final pulumi.Input<String?>? name,

  /// An optional flag to preserve the path that is forwarded to the backend service.
  final pulumi.Input<bool?>? preservePathPrefix,
  final pulumi.Input<String?>? rewrite,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'preservePathPrefix': ?preservePathPrefix,
      'rewrite': ?rewrite,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      preservePathPrefix: pulumi.decodeOptionalInput(
        map['preservePathPrefix'],
        pulumi.decodeBool,
      ),
      rewrite: pulumi.decodeOptionalInput(map['rewrite'], pulumi.decodeString),
    );
  }
}
