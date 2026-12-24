// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_tokens_state_enum_value.dart';
import 'instance_metadata_endpoint_state_enum_value.dart';
import 'instance_metadata_options_state_enum_value.dart';
import 'instance_metadata_protocol_state_enum_value.dart';
import 'instance_metadata_tags_state_enum_value.dart';

/// Definition of InstanceMetadataOptionsResponse
class const InstanceMetadataOptionsResponse({
  /// &lt;p&gt;Indicates whether the HTTP metadata endpoint on your instances is enabled or disabled.&lt;/p&gt; &lt;p&gt;If the value is &lt;code&gt;disabled&lt;/code&gt;, you cannot access your instance metadata.&lt;/p&gt;
  final pulumi.Input<InstanceMetadataEndpointStateEnumValue?>? httpEndpoint,

  /// &lt;p&gt;Indicates whether the IPv6 endpoint for the instance metadata service is enabled or disabled.&lt;/p&gt; &lt;p&gt;Default: &lt;code&gt;disabled&lt;/code&gt; &lt;/p&gt;
  final pulumi.Input<InstanceMetadataProtocolStateEnumValue?>? httpProtocolIpv6,

  /// &lt;p&gt;The maximum number of hops that the metadata token can travel.&lt;/p&gt; &lt;p&gt;Possible values: Integers from &lt;code&gt;1&lt;/code&gt; to &lt;code&gt;64&lt;/code&gt; &lt;/p&gt;
  final pulumi.Input<int?>? httpPutResponseHopLimit,

  /// &lt;p&gt;Indicates whether IMDSv2 is required.&lt;/p&gt; &lt;ul&gt; &lt;li&gt; &lt;p&gt; &lt;code&gt;optional&lt;/code&gt; - IMDSv2 is optional, which means that you can use either IMDSv2 or IMDSv1.&lt;/p&gt; &lt;/li&gt; &lt;li&gt; &lt;p&gt; &lt;code&gt;required&lt;/code&gt; - IMDSv2 is required, which means that IMDSv1 is disabled, and you must use IMDSv2.&lt;/p&gt; &lt;/li&gt; &lt;/ul&gt;
  final pulumi.Input<HttpTokensStateEnumValue?>? httpTokens,

  /// &lt;p&gt;Indicates whether access to instance tags from the instance metadata is enabled or disabled. For more information, see &lt;a href='https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Using_Tags.html#work-with-tags-in-IMDS'&gt;Work with instance tags using the instance metadata&lt;/a&gt;.&lt;/p&gt;
  final pulumi.Input<InstanceMetadataTagsStateEnumValue?>? instanceMetadataTags,

  /// &lt;p&gt;The state of the metadata option changes.&lt;/p&gt; &lt;p&gt; &lt;code&gt;pending&lt;/code&gt; - The metadata options are being updated and the instance is not ready to process metadata traffic with the new selection.&lt;/p&gt; &lt;p&gt; &lt;code&gt;applied&lt;/code&gt; - The metadata options have been successfully applied on the instance.&lt;/p&gt;
  final pulumi.Input<InstanceMetadataOptionsStateEnumValue?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceMetadataEndpointStateEnumValue,
            Map<String, dynamic>
          >(httpEndpoint, (value) => value.toMap()),
      'httpProtocolIpv6':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceMetadataProtocolStateEnumValue,
            Map<String, dynamic>
          >(httpProtocolIpv6, (value) => value.toMap()),
      'httpPutResponseHopLimit': ?httpPutResponseHopLimit,
      'httpTokens':
          ?pulumi.Input.mapOptionalInputValue<
            HttpTokensStateEnumValue,
            Map<String, dynamic>
          >(httpTokens, (value) => value.toMap()),
      'instanceMetadataTags':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceMetadataTagsStateEnumValue,
            Map<String, dynamic>
          >(instanceMetadataTags, (value) => value.toMap()),
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceMetadataOptionsStateEnumValue,
            Map<String, dynamic>
          >(state, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpEndpoint: pulumi.decodeOptionalObjectInput(
        map['httpEndpoint'],
        InstanceMetadataEndpointStateEnumValue.fromMap,
      ),
      httpProtocolIpv6: pulumi.decodeOptionalObjectInput(
        map['httpProtocolIpv6'],
        InstanceMetadataProtocolStateEnumValue.fromMap,
      ),
      httpPutResponseHopLimit: pulumi.decodeOptionalInput(
        map['httpPutResponseHopLimit'],
        pulumi.decodeInt,
      ),
      httpTokens: pulumi.decodeOptionalObjectInput(
        map['httpTokens'],
        HttpTokensStateEnumValue.fromMap,
      ),
      instanceMetadataTags: pulumi.decodeOptionalObjectInput(
        map['instanceMetadataTags'],
        InstanceMetadataTagsStateEnumValue.fromMap,
      ),
      state: pulumi.decodeOptionalObjectInput(
        map['state'],
        InstanceMetadataOptionsStateEnumValue.fromMap,
      ),
    );
  }
}
