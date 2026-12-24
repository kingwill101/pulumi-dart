// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_status_enum_value_response.dart';

/// Definition of ServiceSoftwareOptions
class const ServiceSoftwareOptionsResponse({
  /// &lt;p&gt;The timestamp, in Epoch time, until which you can manually request a service software update. After this date, we automatically update your service software.&lt;/p&gt;
  final pulumi.Input<String?>? automatedUpdateDate,

  /// &lt;p&gt; True if you're able to cancel your service software version update. False if you can't cancel your service software update.&lt;/p&gt;
  final pulumi.Input<bool?>? cancellable,

  /// &lt;p&gt;The current service software version present on the domain.&lt;/p&gt;
  final pulumi.Input<String?>? currentVersion,

  /// &lt;p&gt;A description of the service software update status.&lt;/p&gt;
  final pulumi.Input<String?>? description,

  /// &lt;p&gt;The new service software version, if one is available.&lt;/p&gt;
  final pulumi.Input<String?>? newVersion,

  /// &lt;p&gt;True if a service software is never automatically updated. False if a service software is automatically updated after the automated update date.&lt;/p&gt;
  final pulumi.Input<bool?>? optionalDeployment,

  /// &lt;p&gt;True if you're able to update your service software version. False if you can't update your service software version.&lt;/p&gt;
  final pulumi.Input<bool?>? updateAvailable,

  /// &lt;p&gt;The status of your service software update.&lt;/p&gt;
  final pulumi.Input<DeploymentStatusEnumValueResponse?>? updateStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automatedUpdateDate': ?automatedUpdateDate,
      'cancellable': ?cancellable,
      'currentVersion': ?currentVersion,
      'description': ?description,
      'newVersion': ?newVersion,
      'optionalDeployment': ?optionalDeployment,
      'updateAvailable': ?updateAvailable,
      'updateStatus':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentStatusEnumValueResponse,
            Map<String, dynamic>
          >(updateStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automatedUpdateDate: pulumi.decodeOptionalInput(
        map['automatedUpdateDate'],
        pulumi.decodeString,
      ),
      cancellable: pulumi.decodeOptionalInput(
        map['cancellable'],
        pulumi.decodeBool,
      ),
      currentVersion: pulumi.decodeOptionalInput(
        map['currentVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      newVersion: pulumi.decodeOptionalInput(
        map['newVersion'],
        pulumi.decodeString,
      ),
      optionalDeployment: pulumi.decodeOptionalInput(
        map['optionalDeployment'],
        pulumi.decodeBool,
      ),
      updateAvailable: pulumi.decodeOptionalInput(
        map['updateAvailable'],
        pulumi.decodeBool,
      ),
      updateStatus: pulumi.decodeOptionalObjectInput(
        map['updateStatus'],
        DeploymentStatusEnumValueResponse.fromMap,
      ),
    );
  }
}
