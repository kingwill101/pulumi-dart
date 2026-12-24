// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_link_response.dart';

/// The integration service environment managed api deployment parameters.
class const IntegrationServiceEnvironmentManagedApiDeploymentParametersResponse({
  /// The integration service environment managed api content link for deployment.
  final pulumi.Input<ContentLinkResponse?>? contentLinkDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentLinkDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            ContentLinkResponse,
            Map<String, dynamic>
          >(contentLinkDefinition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentLinkDefinition: pulumi.decodeOptionalObjectInput(
        map['contentLinkDefinition'],
        ContentLinkResponse.fromMap,
      ),
    );
  }
}
