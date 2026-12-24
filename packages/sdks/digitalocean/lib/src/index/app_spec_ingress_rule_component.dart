// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppSpecIngressRuleComponent({
  /// The name of the component to route to.
  final pulumi.Input<String?>? name,

  /// An optional boolean flag to preserve the path that is forwarded to the backend service. By default, the HTTP request path will be trimmed from the left when forwarded to the component.
  final pulumi.Input<bool?>? preservePathPrefix,

  /// An optional field that will rewrite the path of the component to be what is specified here. This is mutually exclusive with `preservePathPrefix`.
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
