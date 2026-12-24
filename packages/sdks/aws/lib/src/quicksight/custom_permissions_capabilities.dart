// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomPermissionsCapabilities({
  /// Ability to perform actions in external services through Action connectors. Valid values: `DENY`.
  final pulumi.Input<String?>? action,

  /// Ability to add or run anomaly detection. Valid values: `DENY`.
  final pulumi.Input<String?>? addOrRunAnomalyDetectionForAnalyses,

  /// Ability to perform analysis-related actions. Valid values: `DENY`.
  final pulumi.Input<String?>? analysis,

  /// Ability to perform automate-related actions. Valid values: `DENY`.
  final pulumi.Input<String?>? automate,

  /// Ability to perform chat-related actions. Valid values: `DENY`.
  final pulumi.Input<String?>? chatAgent,

  /// Ability to create and update email reports. Valid values: `DENY`.
  final pulumi.Input<String?>? createAndUpdateDashboardEmailReports,

  /// Ability to create and update data sources. Valid values: `DENY`.
  final pulumi.Input<String?>? createAndUpdateDataSources,

  /// Ability to create and update datasets. Valid values: `DENY`.
  final pulumi.Input<String?>? createAndUpdateDatasets,

  /// Ability to create and update themes. Valid values: `DENY`.
  final pulumi.Input<String?>? createAndUpdateThemes,

  /// Ability to create and update threshold alerts. Valid values: `DENY`.
  final pulumi.Input<String?>? createAndUpdateThresholdAlerts,

  /// Ability to create chat agents. Valid values: `DENY`.
  final pulumi.Input<String?>? createChatAgents,

  /// Ability to create shared folders. Valid values: `DENY`.
  final pulumi.Input<String?>? createSharedFolders,

  /// Ability to create a SPICE dataset. Valid values: `DENY`.
  final pulumi.Input<String?>? createSpiceDataset,

  /// Ability to perform dashboard-related actions. Valid values: `DENY`.
  final pulumi.Input<String?>? dashboard,

  /// Ability to export to CSV files from the UI. Valid values: `DENY`.
  final pulumi.Input<String?>? exportToCsv,

  /// Ability to export to CSV files in scheduled email reports. Valid values: `DENY`.
  final pulumi.Input<String?>? exportToCsvInScheduledReports,

  /// Ability to export to Excel files from the UI. Valid values: `DENY`.
  final pulumi.Input<String?>? exportToExcel,

  /// Ability to export to Excel files in scheduled email reports. Valid values: `DENY`.
  final pulumi.Input<String?>? exportToExcelInScheduledReports,

  /// Ability to export to PDF files from the UI. Valid values: `DENY`.
  final pulumi.Input<String?>? exportToPdf,

  /// Ability to export to PDF files in scheduled email reports. Valid values: `DENY`.
  final pulumi.Input<String?>? exportToPdfInScheduledReports,

  /// Ability to perform flow-related actions. Valid values: `DENY`.
  final pulumi.Input<String?>? flow,

  /// Ability to include content in scheduled email reports. Valid values: `DENY`.
  final pulumi.Input<String?>? includeContentInScheduledReportsEmail,

  /// Ability to use knowledge bases to specify content from external applications. Valid values: `DENY`.
  final pulumi.Input<String?>? knowledgeBase,

  /// Ability to use UI Agent step to perform tasks on public websites. Valid values: `DENY`.
  final pulumi.Input<String?>? performFlowUiTask,

  /// Ability to print reports. Valid values: `DENY`.
  final pulumi.Input<String?>? printReports,

  /// Ability to enable approvals for flow share. Valid values: `DENY`.
  final pulumi.Input<String?>? publishWithoutApproval,

  /// Ability to rename shared folders. Valid values: `DENY`.
  final pulumi.Input<String?>? renameSharedFolders,

  /// Ability to perform research-related actions. Valid values: `DENY`.
  final pulumi.Input<String?>? research,

  /// Ability to share analyses. Valid values: `DENY`.
  final pulumi.Input<String?>? shareAnalyses,

  /// Ability to share dashboards. Valid values: `DENY`.
  final pulumi.Input<String?>? shareDashboards,

  /// Ability to share data sources. Valid values: `DENY`.
  final pulumi.Input<String?>? shareDataSources,

  /// Ability to share datasets. Valid values: `DENY`.
  final pulumi.Input<String?>? shareDatasets,

  /// Ability to perform space-related actions. Valid values: `DENY`.
  final pulumi.Input<String?>? space,

  /// Ability to subscribe to email reports. Valid values: `DENY`.
  final pulumi.Input<String?>? subscribeDashboardEmailReports,

  /// Ability to use internet to enhance results in Chat Agents, Flows, and Quick Research. Valid values: `DENY`.
  final pulumi.Input<String?>? useAgentWebSearch,

  /// Ability to use Bedrock models for general knowledge step in flows. Valid values: `DENY`.
  final pulumi.Input<String?>? useBedrockModels,

  /// Ability to view account SPICE capacity. Valid values: `DENY`.
  final pulumi.Input<String?>? viewAccountSpiceCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'addOrRunAnomalyDetectionForAnalyses':
          ?addOrRunAnomalyDetectionForAnalyses,
      'analysis': ?analysis,
      'automate': ?automate,
      'chatAgent': ?chatAgent,
      'createAndUpdateDashboardEmailReports':
          ?createAndUpdateDashboardEmailReports,
      'createAndUpdateDataSources': ?createAndUpdateDataSources,
      'createAndUpdateDatasets': ?createAndUpdateDatasets,
      'createAndUpdateThemes': ?createAndUpdateThemes,
      'createAndUpdateThresholdAlerts': ?createAndUpdateThresholdAlerts,
      'createChatAgents': ?createChatAgents,
      'createSharedFolders': ?createSharedFolders,
      'createSpiceDataset': ?createSpiceDataset,
      'dashboard': ?dashboard,
      'exportToCsv': ?exportToCsv,
      'exportToCsvInScheduledReports': ?exportToCsvInScheduledReports,
      'exportToExcel': ?exportToExcel,
      'exportToExcelInScheduledReports': ?exportToExcelInScheduledReports,
      'exportToPdf': ?exportToPdf,
      'exportToPdfInScheduledReports': ?exportToPdfInScheduledReports,
      'flow': ?flow,
      'includeContentInScheduledReportsEmail':
          ?includeContentInScheduledReportsEmail,
      'knowledgeBase': ?knowledgeBase,
      'performFlowUiTask': ?performFlowUiTask,
      'printReports': ?printReports,
      'publishWithoutApproval': ?publishWithoutApproval,
      'renameSharedFolders': ?renameSharedFolders,
      'research': ?research,
      'shareAnalyses': ?shareAnalyses,
      'shareDashboards': ?shareDashboards,
      'shareDataSources': ?shareDataSources,
      'shareDatasets': ?shareDatasets,
      'space': ?space,
      'subscribeDashboardEmailReports': ?subscribeDashboardEmailReports,
      'useAgentWebSearch': ?useAgentWebSearch,
      'useBedrockModels': ?useBedrockModels,
      'viewAccountSpiceCapacity': ?viewAccountSpiceCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      addOrRunAnomalyDetectionForAnalyses: pulumi.decodeOptionalInput(
        map['addOrRunAnomalyDetectionForAnalyses'],
        pulumi.decodeString,
      ),
      analysis: pulumi.decodeOptionalInput(
        map['analysis'],
        pulumi.decodeString,
      ),
      automate: pulumi.decodeOptionalInput(
        map['automate'],
        pulumi.decodeString,
      ),
      chatAgent: pulumi.decodeOptionalInput(
        map['chatAgent'],
        pulumi.decodeString,
      ),
      createAndUpdateDashboardEmailReports: pulumi.decodeOptionalInput(
        map['createAndUpdateDashboardEmailReports'],
        pulumi.decodeString,
      ),
      createAndUpdateDataSources: pulumi.decodeOptionalInput(
        map['createAndUpdateDataSources'],
        pulumi.decodeString,
      ),
      createAndUpdateDatasets: pulumi.decodeOptionalInput(
        map['createAndUpdateDatasets'],
        pulumi.decodeString,
      ),
      createAndUpdateThemes: pulumi.decodeOptionalInput(
        map['createAndUpdateThemes'],
        pulumi.decodeString,
      ),
      createAndUpdateThresholdAlerts: pulumi.decodeOptionalInput(
        map['createAndUpdateThresholdAlerts'],
        pulumi.decodeString,
      ),
      createChatAgents: pulumi.decodeOptionalInput(
        map['createChatAgents'],
        pulumi.decodeString,
      ),
      createSharedFolders: pulumi.decodeOptionalInput(
        map['createSharedFolders'],
        pulumi.decodeString,
      ),
      createSpiceDataset: pulumi.decodeOptionalInput(
        map['createSpiceDataset'],
        pulumi.decodeString,
      ),
      dashboard: pulumi.decodeOptionalInput(
        map['dashboard'],
        pulumi.decodeString,
      ),
      exportToCsv: pulumi.decodeOptionalInput(
        map['exportToCsv'],
        pulumi.decodeString,
      ),
      exportToCsvInScheduledReports: pulumi.decodeOptionalInput(
        map['exportToCsvInScheduledReports'],
        pulumi.decodeString,
      ),
      exportToExcel: pulumi.decodeOptionalInput(
        map['exportToExcel'],
        pulumi.decodeString,
      ),
      exportToExcelInScheduledReports: pulumi.decodeOptionalInput(
        map['exportToExcelInScheduledReports'],
        pulumi.decodeString,
      ),
      exportToPdf: pulumi.decodeOptionalInput(
        map['exportToPdf'],
        pulumi.decodeString,
      ),
      exportToPdfInScheduledReports: pulumi.decodeOptionalInput(
        map['exportToPdfInScheduledReports'],
        pulumi.decodeString,
      ),
      flow: pulumi.decodeOptionalInput(map['flow'], pulumi.decodeString),
      includeContentInScheduledReportsEmail: pulumi.decodeOptionalInput(
        map['includeContentInScheduledReportsEmail'],
        pulumi.decodeString,
      ),
      knowledgeBase: pulumi.decodeOptionalInput(
        map['knowledgeBase'],
        pulumi.decodeString,
      ),
      performFlowUiTask: pulumi.decodeOptionalInput(
        map['performFlowUiTask'],
        pulumi.decodeString,
      ),
      printReports: pulumi.decodeOptionalInput(
        map['printReports'],
        pulumi.decodeString,
      ),
      publishWithoutApproval: pulumi.decodeOptionalInput(
        map['publishWithoutApproval'],
        pulumi.decodeString,
      ),
      renameSharedFolders: pulumi.decodeOptionalInput(
        map['renameSharedFolders'],
        pulumi.decodeString,
      ),
      research: pulumi.decodeOptionalInput(
        map['research'],
        pulumi.decodeString,
      ),
      shareAnalyses: pulumi.decodeOptionalInput(
        map['shareAnalyses'],
        pulumi.decodeString,
      ),
      shareDashboards: pulumi.decodeOptionalInput(
        map['shareDashboards'],
        pulumi.decodeString,
      ),
      shareDataSources: pulumi.decodeOptionalInput(
        map['shareDataSources'],
        pulumi.decodeString,
      ),
      shareDatasets: pulumi.decodeOptionalInput(
        map['shareDatasets'],
        pulumi.decodeString,
      ),
      space: pulumi.decodeOptionalInput(map['space'], pulumi.decodeString),
      subscribeDashboardEmailReports: pulumi.decodeOptionalInput(
        map['subscribeDashboardEmailReports'],
        pulumi.decodeString,
      ),
      useAgentWebSearch: pulumi.decodeOptionalInput(
        map['useAgentWebSearch'],
        pulumi.decodeString,
      ),
      useBedrockModels: pulumi.decodeOptionalInput(
        map['useBedrockModels'],
        pulumi.decodeString,
      ),
      viewAccountSpiceCapacity: pulumi.decodeOptionalInput(
        map['viewAccountSpiceCapacity'],
        pulumi.decodeString,
      ),
    );
  }
}
