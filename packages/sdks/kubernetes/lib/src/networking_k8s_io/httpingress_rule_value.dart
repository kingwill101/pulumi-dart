// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'httpingress_path.dart';

/// HTTPIngressRuleValue is a list of http selectors pointing to backends. In the example: http://&lt;host&gt;/&lt;path&gt;?&lt;searchpart&gt; -&gt; backend where where parts of the url correspond to RFC 3986, this resource will be used to match against everything after the last '/' and before the first '?' or '#'.
class const HTTPIngressRuleValue({
  /// paths is a collection of paths that map requests to backends.
  required final pulumi.Input<List<HTTPIngressPath>> paths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'paths':
          pulumi.Input.mapInputValue<
            List<HTTPIngressPath>,
            List<Map<String, dynamic>>
          >(
            paths,
            (value) =>
                pulumi.Input.encodeList<HTTPIngressPath, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      paths: pulumi.decodeInput(
        map['paths'],
        (value) => pulumi.decodeObjectList(value, HTTPIngressPath.fromMap),
      ),
    );
  }
}
