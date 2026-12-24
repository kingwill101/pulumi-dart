// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityProfileCustomInterceptProfile({
  /// The Intercept Endpoint Group to which matching traffic should be intercepted.
  /// Format: projects/{project_id}/locations/global/interceptEndpointGroups/{endpoint_group_id}
  required final pulumi.Input<String> interceptEndpointGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'interceptEndpointGroup': interceptEndpointGroup};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interceptEndpointGroup: pulumi.decodeInput(
        map['interceptEndpointGroup'],
        pulumi.decodeString,
      ),
    );
  }
}
