// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_live_view_component_response.dart';

/// Application Live View properties payload
class const ApplicationLiveViewPropertiesResponse({
  /// Component details of Application Live View
  required final pulumi.Input<List<ApplicationLiveViewComponentResponse>>
  components,

  /// State of the Application Live View.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'components':
          pulumi.Input.mapInputValue<
            List<ApplicationLiveViewComponentResponse>,
            List<Map<String, dynamic>>
          >(
            components,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationLiveViewComponentResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      components: pulumi.decodeInput(
        map['components'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationLiveViewComponentResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
