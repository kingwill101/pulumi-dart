// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'httpingress_path_patch_networking_k8s_io_v1beta1.dart';

/// HTTPIngressRuleValue is a list of http selectors pointing to backends. In the example: http://&lt;host&gt;/&lt;path&gt;?&lt;searchpart&gt; -&gt; backend where where parts of the url correspond to RFC 3986, this resource will be used to match against everything after the last '/' and before the first '?' or '#'.
class const HTTPIngressRuleValuePatchNetworkingK8sIoV1beta1({
  /// A collection of paths that map requests to backends.
  final pulumi.Input<List<HTTPIngressPathPatchNetworkingK8sIoV1beta1>?>? paths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'paths':
          ?pulumi.Input.mapOptionalInputValue<
            List<HTTPIngressPathPatchNetworkingK8sIoV1beta1>,
            List<Map<String, dynamic>>
          >(
            paths,
            (value) =>
                pulumi.Input.encodeList<
                  HTTPIngressPathPatchNetworkingK8sIoV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      paths: pulumi.decodeOptionalInput(
        map['paths'],
        (value) => pulumi.decodeObjectList(
          value,
          HTTPIngressPathPatchNetworkingK8sIoV1beta1.fromMap,
        ),
      ),
    );
  }
}
