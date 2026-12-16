/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:interviewx_server/src/generated/coding_submission.dart'
    as _ipoqggxz;
import 'package:interviewx_server/src/generated/dto/coding_challenge_view.dart'
    as _id8ggji3;
import 'package:interviewx_server/src/generated/dto/resume_view.dart'
    as _ik9czh5a;
import 'package:interviewx_server/src/generated/dto/skill_input.dart'
    as _id67s48p;
import 'package:interviewx_server/src/generated/question_bank.dart'
    as _i00rhbns;
import 'package:interviewx_server/src/generated/user_skill.dart' as _iadibljo;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'activity_log.dart' as _ipk33df5;
import 'ai_usage_log.dart' as _itd65fk1;
import 'answer_evaluation.dart' as _iqj9lmlw;
import 'app_notification.dart' as _ip1vhxmg;
import 'app_user_profile.dart' as _immb77v6;
import 'bookmarked_question.dart' as _ikuv4l70;
import 'coding_challenge.dart' as _iwux8vo8;
import 'coding_submission.dart' as _ikbze85c;
import 'coding_test_case.dart' as _ioauwl34;
import 'dto/account_info.dart' as _ib5dqv9v;
import 'dto/activity_item.dart' as _i8pa7jax;
import 'dto/admin_overview.dart' as _i7kjma8y;
import 'dto/admin_report_page.dart' as _imkeosyn;
import 'dto/admin_report_row.dart' as _it8jc2t6;
import 'dto/admin_user_page.dart' as _i7f2lxcn;
import 'dto/admin_user_row.dart' as _it7ijy4z;
import 'dto/ai_status.dart' as _i8gebmi8;
import 'dto/analytics_data.dart' as _i5bxlsqe;
import 'dto/app_exception.dart' as _i2bomax4;
import 'dto/coach_plan.dart' as _iihme19a;
import 'dto/coding_case_result.dart' as _ijamtf7r;
import 'dto/coding_challenge_view.dart' as _iz708bvu;
import 'dto/coding_run_result.dart' as _i4n73mny;
import 'dto/coding_status.dart' as _ih6wusla;
import 'dto/dashboard_data.dart' as _ibjzjcoi;
import 'dto/dashboard_stats.dart' as _iplfbp5i;
import 'dto/history_item.dart' as _ivbrwnxf;
import 'dto/history_page.dart' as _iiukodyv;
import 'dto/interview_config.dart' as _idd2grlg;
import 'dto/interview_summary.dart' as _i2vig9w8;
import 'dto/interview_view.dart' as _ifzlf0aj;
import 'dto/job_description_analysis.dart' as _i8sr7u9h;
import 'dto/my_profile.dart' as _ihdebs4p;
import 'dto/notification_page.dart' as _i1z9j9vm;
import 'dto/profile_update_request.dart' as _i6u6eovr;
import 'dto/progress_point.dart' as _iu4q6uiz;
import 'dto/question_bank_item.dart' as _i1yykhds;
import 'dto/question_bank_page.dart' as _i521dlcu;
import 'dto/report_item.dart' as _it35s6ah;
import 'dto/report_view.dart' as _i4fyhh1g;
import 'dto/resume_view.dart' as _i52b4g8y;
import 'dto/score_bucket.dart' as _i1tgoznq;
import 'dto/settings_update_request.dart' as _ivq54fxl;
import 'dto/skill_input.dart' as _iolsye6h;
import 'dto/topic_stat.dart' as _is7rz342;
import 'enums/ai_task.dart' as _icvu4qwl;
import 'enums/analytics_range.dart' as _ih7ar1dl;
import 'enums/answer_input_mode.dart' as _ibll8m77;
import 'enums/answer_mode.dart' as _icgym6xw;
import 'enums/content_source.dart' as _ivdjcbga;
import 'enums/difficulty.dart' as _itkyyl7m;
import 'enums/execution_mode.dart' as _iowv47ym;
import 'enums/experience_level.dart' as _is783gn9;
import 'enums/history_sort.dart' as _iw5mo7a6;
import 'enums/interview_type.dart' as _i2cc49ku;
import 'enums/notification_kind.dart' as _ivjbs79x;
import 'enums/question_category.dart' as _i1jwn7ia;
import 'enums/recommendation_kind.dart' as _in356scn;
import 'enums/session_status.dart' as _itpjy78q;
import 'enums/submission_status.dart' as _iw6m0r5b;
import 'enums/theme_preference.dart' as _ilc1srru;
import 'enums/user_role.dart' as _iez5w9yk;
import 'interview_answer.dart' as _ix4ig0iz;
import 'interview_question.dart' as _i8k6iyqo;
import 'interview_report.dart' as _ims23fcp;
import 'interview_session.dart' as _i9n1b78p;
import 'learning_recommendation.dart' as _i9f3efp3;
import 'question_bank.dart' as _idrwckqi;
import 'resume_analysis.dart' as _ifzpz3mv;
import 'resume_record.dart' as _i4uu234l;
import 'user_settings.dart' as _iy88a0nt;
import 'user_skill.dart' as _i1llxlg0;
export 'activity_log.dart';
export 'ai_usage_log.dart';
export 'answer_evaluation.dart';
export 'app_notification.dart';
export 'app_user_profile.dart';
export 'bookmarked_question.dart';
export 'coding_challenge.dart';
export 'coding_submission.dart';
export 'coding_test_case.dart';
export 'dto/account_info.dart';
export 'dto/activity_item.dart';
export 'dto/admin_overview.dart';
export 'dto/admin_report_page.dart';
export 'dto/admin_report_row.dart';
export 'dto/admin_user_page.dart';
export 'dto/admin_user_row.dart';
export 'dto/ai_status.dart';
export 'dto/analytics_data.dart';
export 'dto/app_exception.dart';
export 'dto/coach_plan.dart';
export 'dto/coding_case_result.dart';
export 'dto/coding_challenge_view.dart';
export 'dto/coding_run_result.dart';
export 'dto/coding_status.dart';
export 'dto/dashboard_data.dart';
export 'dto/dashboard_stats.dart';
export 'dto/history_item.dart';
export 'dto/history_page.dart';
export 'dto/interview_config.dart';
export 'dto/interview_summary.dart';
export 'dto/interview_view.dart';
export 'dto/job_description_analysis.dart';
export 'dto/my_profile.dart';
export 'dto/notification_page.dart';
export 'dto/profile_update_request.dart';
export 'dto/progress_point.dart';
export 'dto/question_bank_item.dart';
export 'dto/question_bank_page.dart';
export 'dto/report_item.dart';
export 'dto/report_view.dart';
export 'dto/resume_view.dart';
export 'dto/score_bucket.dart';
export 'dto/settings_update_request.dart';
export 'dto/skill_input.dart';
export 'dto/topic_stat.dart';
export 'enums/ai_task.dart';
export 'enums/analytics_range.dart';
export 'enums/answer_input_mode.dart';
export 'enums/answer_mode.dart';
export 'enums/content_source.dart';
export 'enums/difficulty.dart';
export 'enums/execution_mode.dart';
export 'enums/experience_level.dart';
export 'enums/history_sort.dart';
export 'enums/interview_type.dart';
export 'enums/notification_kind.dart';
export 'enums/question_category.dart';
export 'enums/recommendation_kind.dart';
export 'enums/session_status.dart';
export 'enums/submission_status.dart';
export 'enums/theme_preference.dart';
export 'enums/user_role.dart';
export 'interview_answer.dart';
export 'interview_question.dart';
export 'interview_report.dart';
export 'interview_session.dart';
export 'learning_recommendation.dart';
export 'question_bank.dart';
export 'resume_analysis.dart';
export 'resume_record.dart';
export 'user_settings.dart';
export 'user_skill.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ipk33df5.ActivityLog>,
          _is.getType<_itd65fk1.AiUsageLog>,
          _is.getType<_iqj9lmlw.AnswerEvaluation>,
          _is.getType<_ip1vhxmg.AppNotification>,
          _is.getType<_immb77v6.AppUserProfile>,
          _is.getType<_ikuv4l70.BookmarkedQuestion>,
          _is.getType<_iwux8vo8.CodingChallenge>,
          _is.getType<_ikbze85c.CodingSubmission>,
          _is.getType<_ioauwl34.CodingTestCase>,
          _is.getType<_ib5dqv9v.AccountInfo>,
          _is.getType<_i8pa7jax.ActivityItem>,
          _is.getType<_i7kjma8y.AdminOverview>,
          _is.getType<_imkeosyn.AdminReportPage>,
          _is.getType<_it8jc2t6.AdminReportRow>,
          _is.getType<_i7f2lxcn.AdminUserPage>,
          _is.getType<_it7ijy4z.AdminUserRow>,
          _is.getType<_i8gebmi8.AiStatus>,
          _is.getType<_i5bxlsqe.AnalyticsData>,
          _is.getType<_i2bomax4.AppException>,
          _is.getType<_iihme19a.CoachPlan>,
          _is.getType<_ijamtf7r.CodingCaseResult>,
          _is.getType<_iz708bvu.CodingChallengeView>,
          _is.getType<_i4n73mny.CodingRunResult>,
          _is.getType<_ih6wusla.CodingStatus>,
          _is.getType<_ibjzjcoi.DashboardData>,
          _is.getType<_iplfbp5i.DashboardStats>,
          _is.getType<_ivbrwnxf.HistoryItem>,
          _is.getType<_iiukodyv.HistoryPage>,
          _is.getType<_idd2grlg.InterviewConfig>,
          _is.getType<_i2vig9w8.InterviewSummary>,
          _is.getType<_ifzlf0aj.InterviewView>,
          _is.getType<_i8sr7u9h.JobDescriptionAnalysis>,
          _is.getType<_ihdebs4p.MyProfile>,
          _is.getType<_i1z9j9vm.NotificationPage>,
          _is.getType<_i6u6eovr.ProfileUpdateRequest>,
          _is.getType<_iu4q6uiz.ProgressPoint>,
          _is.getType<_i1yykhds.QuestionBankItem>,
          _is.getType<_i521dlcu.QuestionBankPage>,
          _is.getType<_it35s6ah.ReportItem>,
          _is.getType<_i4fyhh1g.ReportView>,
          _is.getType<_i52b4g8y.ResumeView>,
          _is.getType<_i1tgoznq.ScoreBucket>,
          _is.getType<_ivq54fxl.SettingsUpdateRequest>,
          _is.getType<_iolsye6h.SkillInput>,
          _is.getType<_is7rz342.TopicStat>,
          _is.getType<_icvu4qwl.AiTask>,
          _is.getType<_ih7ar1dl.AnalyticsRange>,
          _is.getType<_ibll8m77.AnswerInputMode>,
          _is.getType<_icgym6xw.AnswerMode>,
          _is.getType<_ivdjcbga.ContentSource>,
          _is.getType<_itkyyl7m.Difficulty>,
          _is.getType<_iowv47ym.ExecutionMode>,
          _is.getType<_is783gn9.ExperienceLevel>,
          _is.getType<_iw5mo7a6.HistorySort>,
          _is.getType<_i2cc49ku.InterviewType>,
          _is.getType<_ivjbs79x.NotificationKind>,
          _is.getType<_i1jwn7ia.QuestionCategory>,
          _is.getType<_in356scn.RecommendationKind>,
          _is.getType<_itpjy78q.SessionStatus>,
          _is.getType<_iw6m0r5b.SubmissionStatus>,
          _is.getType<_ilc1srru.ThemePreference>,
          _is.getType<_iez5w9yk.UserRole>,
          _is.getType<_ix4ig0iz.InterviewAnswer>,
          _is.getType<_i8k6iyqo.InterviewQuestion>,
          _is.getType<_ims23fcp.InterviewReport>,
          _is.getType<_i9n1b78p.InterviewSession>,
          _is.getType<_i9f3efp3.LearningRecommendation>,
          _is.getType<_idrwckqi.QuestionBank>,
          _is.getType<_ifzpz3mv.ResumeAnalysis>,
          _is.getType<_i4uu234l.ResumeRecord>,
          _is.getType<_iy88a0nt.UserSettings>,
          _is.getType<_i1llxlg0.UserSkill>,
          _is.getType<_ipk33df5.ActivityLog?>,
          _is.getType<_itd65fk1.AiUsageLog?>,
          _is.getType<_iqj9lmlw.AnswerEvaluation?>,
          _is.getType<_ip1vhxmg.AppNotification?>,
          _is.getType<_immb77v6.AppUserProfile?>,
          _is.getType<_ikuv4l70.BookmarkedQuestion?>,
          _is.getType<_iwux8vo8.CodingChallenge?>,
          _is.getType<_ikbze85c.CodingSubmission?>,
          _is.getType<_ioauwl34.CodingTestCase?>,
          _is.getType<_ib5dqv9v.AccountInfo?>,
          _is.getType<_i8pa7jax.ActivityItem?>,
          _is.getType<_i7kjma8y.AdminOverview?>,
          _is.getType<_imkeosyn.AdminReportPage?>,
          _is.getType<_it8jc2t6.AdminReportRow?>,
          _is.getType<_i7f2lxcn.AdminUserPage?>,
          _is.getType<_it7ijy4z.AdminUserRow?>,
          _is.getType<_i8gebmi8.AiStatus?>,
          _is.getType<_i5bxlsqe.AnalyticsData?>,
          _is.getType<_i2bomax4.AppException?>,
          _is.getType<_iihme19a.CoachPlan?>,
          _is.getType<_ijamtf7r.CodingCaseResult?>,
          _is.getType<_iz708bvu.CodingChallengeView?>,
          _is.getType<_i4n73mny.CodingRunResult?>,
          _is.getType<_ih6wusla.CodingStatus?>,
          _is.getType<_ibjzjcoi.DashboardData?>,
          _is.getType<_iplfbp5i.DashboardStats?>,
          _is.getType<_ivbrwnxf.HistoryItem?>,
          _is.getType<_iiukodyv.HistoryPage?>,
          _is.getType<_idd2grlg.InterviewConfig?>,
          _is.getType<_i2vig9w8.InterviewSummary?>,
          _is.getType<_ifzlf0aj.InterviewView?>,
          _is.getType<_i8sr7u9h.JobDescriptionAnalysis?>,
          _is.getType<_ihdebs4p.MyProfile?>,
          _is.getType<_i1z9j9vm.NotificationPage?>,
          _is.getType<_i6u6eovr.ProfileUpdateRequest?>,
          _is.getType<_iu4q6uiz.ProgressPoint?>,
          _is.getType<_i1yykhds.QuestionBankItem?>,
          _is.getType<_i521dlcu.QuestionBankPage?>,
          _is.getType<_it35s6ah.ReportItem?>,
          _is.getType<_i4fyhh1g.ReportView?>,
          _is.getType<_i52b4g8y.ResumeView?>,
          _is.getType<_i1tgoznq.ScoreBucket?>,
          _is.getType<_ivq54fxl.SettingsUpdateRequest?>,
          _is.getType<_iolsye6h.SkillInput?>,
          _is.getType<_is7rz342.TopicStat?>,
          _is.getType<_icvu4qwl.AiTask?>,
          _is.getType<_ih7ar1dl.AnalyticsRange?>,
          _is.getType<_ibll8m77.AnswerInputMode?>,
          _is.getType<_icgym6xw.AnswerMode?>,
          _is.getType<_ivdjcbga.ContentSource?>,
          _is.getType<_itkyyl7m.Difficulty?>,
          _is.getType<_iowv47ym.ExecutionMode?>,
          _is.getType<_is783gn9.ExperienceLevel?>,
          _is.getType<_iw5mo7a6.HistorySort?>,
          _is.getType<_i2cc49ku.InterviewType?>,
          _is.getType<_ivjbs79x.NotificationKind?>,
          _is.getType<_i1jwn7ia.QuestionCategory?>,
          _is.getType<_in356scn.RecommendationKind?>,
          _is.getType<_itpjy78q.SessionStatus?>,
          _is.getType<_iw6m0r5b.SubmissionStatus?>,
          _is.getType<_ilc1srru.ThemePreference?>,
          _is.getType<_iez5w9yk.UserRole?>,
          _is.getType<_ix4ig0iz.InterviewAnswer?>,
          _is.getType<_i8k6iyqo.InterviewQuestion?>,
          _is.getType<_ims23fcp.InterviewReport?>,
          _is.getType<_i9n1b78p.InterviewSession?>,
          _is.getType<_i9f3efp3.LearningRecommendation?>,
          _is.getType<_idrwckqi.QuestionBank?>,
          _is.getType<_ifzpz3mv.ResumeAnalysis?>,
          _is.getType<_i4uu234l.ResumeRecord?>,
          _is.getType<_iy88a0nt.UserSettings?>,
          _is.getType<_i1llxlg0.UserSkill?>,
          _is.getType<List<String>>,
          _is.getType<Map<String, String>>,
          _is.getType<List<_ioauwl34.CodingTestCase>>,
          _is.getType<List<_ioauwl34.CodingTestCase>?>,
          _is.getType<Map<String, int>>,
          _is.getType<List<_it8jc2t6.AdminReportRow>>,
          _is.getType<List<_it7ijy4z.AdminUserRow>>,
          _is.getType<List<_iu4q6uiz.ProgressPoint>>,
          _is.getType<List<_i1tgoznq.ScoreBucket>>,
          _is.getType<List<_is7rz342.TopicStat>>,
          _is.getType<Map<String, double>>,
          _is.getType<List<_i9f3efp3.LearningRecommendation>>,
          _is.getType<List<_i1yykhds.QuestionBankItem>>,
          _is.getType<List<_ijamtf7r.CodingCaseResult>>,
          _is.getType<List<_i2vig9w8.InterviewSummary>>,
          _is.getType<List<_i8pa7jax.ActivityItem>>,
          _is.getType<List<_ivbrwnxf.HistoryItem>>,
          _is.getType<List<_i8k6iyqo.InterviewQuestion>>,
          _is.getType<List<_ix4ig0iz.InterviewAnswer>>,
          _is.getType<List<_i1llxlg0.UserSkill>>,
          _is.getType<List<_ip1vhxmg.AppNotification>>,
          _is.getType<List<_it35s6ah.ReportItem>>,
          _is.getType<List<int>>,
          _is.getType<List<_id8ggji3.CodingChallengeView>>,
          _is.getType<List<_ipoqggxz.CodingSubmission>>,
          _is.getType<List<_iadibljo.UserSkill>>,
          _is.getType<List<_id67s48p.SkillInput>>,
          _is.getType<List<_i00rhbns.QuestionBank>>,
          _is.getType<List<_ik9czh5a.ResumeView>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'ActivityLog',
          'AiUsageLog',
          'AnswerEvaluation',
          'AppNotification',
          'AppUserProfile',
          'BookmarkedQuestion',
          'CodingChallenge',
          'CodingSubmission',
          'CodingTestCase',
          'AccountInfo',
          'ActivityItem',
          'AdminOverview',
          'AdminReportPage',
          'AdminReportRow',
          'AdminUserPage',
          'AdminUserRow',
          'AiStatus',
          'AnalyticsData',
          'AppException',
          'CoachPlan',
          'CodingCaseResult',
          'CodingChallengeView',
          'CodingRunResult',
          'CodingStatus',
          'DashboardData',
          'DashboardStats',
          'HistoryItem',
          'HistoryPage',
          'InterviewConfig',
          'InterviewSummary',
          'InterviewView',
          'JobDescriptionAnalysis',
          'MyProfile',
          'NotificationPage',
          'ProfileUpdateRequest',
          'ProgressPoint',
          'QuestionBankItem',
          'QuestionBankPage',
          'ReportItem',
          'ReportView',
          'ResumeView',
          'ScoreBucket',
          'SettingsUpdateRequest',
          'SkillInput',
          'TopicStat',
          'AiTask',
          'AnalyticsRange',
          'AnswerInputMode',
          'AnswerMode',
          'ContentSource',
          'Difficulty',
          'ExecutionMode',
          'ExperienceLevel',
          'HistorySort',
          'InterviewType',
          'NotificationKind',
          'QuestionCategory',
          'RecommendationKind',
          'SessionStatus',
          'SubmissionStatus',
          'ThemePreference',
          'UserRole',
          'InterviewAnswer',
          'InterviewQuestion',
          'InterviewReport',
          'InterviewSession',
          'LearningRecommendation',
          'QuestionBank',
          'ResumeAnalysis',
          'ResumeRecord',
          'UserSettings',
          'UserSkill',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'activity_log',
      dartName: 'ActivityLog',
      schema: 'public',
      module: 'interviewx',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'action',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'entityType',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'entityId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'details',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'activity_log_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'activity_log_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'activity_log_action_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'action',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ai_usage_log',
      dartName: 'AiUsageLog',
      schema: 'public',
      module: 'interviewx',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'task',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AiTask',
        ),
        _isp.ColumnDefinition(
          name: 'model',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'promptTokens',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'completionTokens',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'latencyMs',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'success',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'errorCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'ai_usage_log_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ai_usage_log_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'answer_evaluation',
      dartName: 'AnswerEvaluation',
      schema: 'public',
      module: 'interviewx',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'interviewId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'answerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'relevance',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'technicalAccuracy',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'completeness',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'clarity',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'communication',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'problemSolving',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'overallScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'scoreRationale',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'feedback',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'positives',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'missingConcepts',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'mistakes',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'suggestions',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'improvedAnswer',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'studyTopics',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'starSituation',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'starTask',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'starAction',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'starResult',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'starFeedback',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'source',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ContentSource',
        ),
        _isp.ColumnDefinition(
          name: 'model',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'promptTokens',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'completionTokens',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'answer_evaluation_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'answer_evaluation_fk_1',
          columns: ['interviewId'],
          referenceTable: 'interview_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'answer_evaluation_fk_2',
          columns: ['answerId'],
          referenceTable: 'interview_answer',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'answer_evaluation_answer_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'answerId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'answer_evaluation_session_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'interviewId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'answer_evaluation_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'app_notification',
      dartName: 'AppNotification',
      schema: 'public',
      module: 'interviewx',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:NotificationKind',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'body',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'link',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isRead',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'app_notification_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'app_notification_owner_read_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isRead',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'app_notification_owner_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'app_user_profile',
      dartName: 'AppUserProfile',
      schema: 'public',
      module: 'interviewx',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'fullName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'imageUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'education',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'experienceLevel',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'protocol:ExperienceLevel?',
        ),
        _isp.ColumnDefinition(
          name: 'targetRole',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'careerInterests',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:UserRole',
          columnDefault: '\'user\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'app_user_profile_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'app_user_profile_auth_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'app_user_profile_email_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'bookmarked_question',
      dartName: 'BookmarkedQuestion',
      schema: 'public',
      module: 'interviewx',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'questionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'bookmarked_question_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'bookmarked_question_fk_1',
          columns: ['questionId'],
          referenceTable: 'question_bank',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'bookmarked_question_owner_question_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'questionId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'coding_challenge',
      dartName: 'CodingChallenge',
      schema: 'public',
      module: 'interviewx',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'slug',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'statement',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'difficulty',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:Difficulty',
        ),
        _isp.ColumnDefinition(
          name: 'tags',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'starterCode',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'Map<String,String>',
        ),
        _isp.ColumnDefinition(
          name: 'sampleTests',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:CodingTestCase>',
        ),
        _isp.ColumnDefinition(
          name: 'hiddenTests',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'List<protocol:CodingTestCase>?',
        ),
        _isp.ColumnDefinition(
          name: 'isDemo',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'coding_challenge_slug_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'slug',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'coding_challenge_difficulty_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'difficulty',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'coding_submission',
      dartName: 'CodingSubmission',
      schema: 'public',
      module: 'interviewx',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'challengeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'language',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:SubmissionStatus',
        ),
        _isp.ColumnDefinition(
          name: 'executionMode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ExecutionMode',
        ),
        _isp.ColumnDefinition(
          name: 'passedCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'totalCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'runtimeMs',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'output',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'errorMessage',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'coding_submission_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'coding_submission_fk_1',
          columns: ['challengeId'],
          referenceTable: 'coding_challenge',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'coding_submission_owner_challenge_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'challengeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'interview_answer',
      dartName: 'InterviewAnswer',
      schema: 'public',
      module: 'interviewx',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'interviewId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'questionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'text',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'inputMode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AnswerInputMode',
          columnDefault: '\'text\'',
        ),
        _isp.ColumnDefinition(
          name: 'skipped',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'timeSpentSeconds',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'submittedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'interview_answer_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'interview_answer_fk_1',
          columns: ['interviewId'],
          referenceTable: 'interview_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'interview_answer_fk_2',
          columns: ['questionId'],
          referenceTable: 'interview_question',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'interview_answer_question_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'questionId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'interview_answer_session_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'interviewId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'interview_answer_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'interview_question',
      dartName: 'InterviewQuestion',
      schema: 'public',
      module: 'interviewx',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'interviewId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'orderIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'text',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:QuestionCategory',
        ),
        _isp.ColumnDefinition(
          name: 'topic',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'hint',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isFollowUp',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'parentQuestionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'bankQuestionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'source',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ContentSource',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'interview_question_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'interview_question_fk_1',
          columns: ['interviewId'],
          referenceTable: 'interview_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'interview_question_session_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'interviewId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'orderIndex',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'interview_question_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'interview_report',
      dartName: 'InterviewReport',
      schema: 'public',
      module: 'interviewx',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'interviewId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'overallScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'technicalScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'hrScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'communicationScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'topicScores',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'Map<String,double>',
        ),
        _isp.ColumnDefinition(
          name: 'summary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'strengths',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'weaknesses',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'recommendations',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'source',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ContentSource',
        ),
        _isp.ColumnDefinition(
          name: 'model',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'interview_report_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'interview_report_fk_1',
          columns: ['interviewId'],
          referenceTable: 'interview_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'interview_report_session_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'interviewId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'interview_report_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'interview_session',
      dartName: 'InterviewSession',
      schema: 'public',
      module: 'interviewx',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'resumeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'jobRole',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'experienceLevel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ExperienceLevel',
        ),
        _isp.ColumnDefinition(
          name: 'interviewType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:InterviewType',
        ),
        _isp.ColumnDefinition(
          name: 'difficulty',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:Difficulty',
        ),
        _isp.ColumnDefinition(
          name: 'durationMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'plannedQuestionCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'answerMode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AnswerMode',
        ),
        _isp.ColumnDefinition(
          name: 'subjects',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'jobDescription',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'followUpsEnabled',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'hintsEnabled',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'timerEnabled',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'readAloudEnabled',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:SessionStatus',
          columnDefault: '\'inProgress\'',
        ),
        _isp.ColumnDefinition(
          name: 'questionSource',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ContentSource',
        ),
        _isp.ColumnDefinition(
          name: 'elapsedSeconds',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'finalScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'isDemo',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'completedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'interview_session_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'interview_session_fk_1',
          columns: ['resumeId'],
          referenceTable: 'resume_record',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'interview_session_owner_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'interview_session_owner_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'learning_recommendation',
      dartName: 'LearningRecommendation',
      schema: 'public',
      module: 'interviewx',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RecommendationKind',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'body',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'topic',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'priority',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'source',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ContentSource',
        ),
        _isp.ColumnDefinition(
          name: 'dismissed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'learning_recommendation_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'learning_recommendation_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'dismissed',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'question_bank',
      dartName: 'QuestionBank',
      schema: 'public',
      module: 'interviewx',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:QuestionCategory',
        ),
        _isp.ColumnDefinition(
          name: 'subject',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'topic',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'difficulty',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:Difficulty',
        ),
        _isp.ColumnDefinition(
          name: 'text',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'explanation',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'hint',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'sampleAnswer',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'tags',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'isDemo',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'question_bank_category_difficulty_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'category',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'difficulty',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'question_bank_subject_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'subject',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'resume_analysis',
      dartName: 'ResumeAnalysis',
      schema: 'public',
      module: 'interviewx',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'resumeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'targetRole',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'summary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'skills',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'education',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'projects',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'experience',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'certifications',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'strengths',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'improvements',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'missingSkills',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'recommendedQuestions',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'roleRelevanceScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'source',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ContentSource',
        ),
        _isp.ColumnDefinition(
          name: 'model',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'resume_analysis_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'resume_analysis_fk_1',
          columns: ['resumeId'],
          referenceTable: 'resume_record',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'resume_analysis_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'resume_analysis_resume_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'resumeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'resume_record',
      dartName: 'ResumeRecord',
      schema: 'public',
      module: 'interviewx',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'fileName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'mimeType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sizeBytes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'contentHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'storagePath',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'extractedText',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'resume_record_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'resume_record_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_settings',
      dartName: 'UserSettings',
      schema: 'public',
      module: 'interviewx',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'themeMode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ThemePreference',
          columnDefault: '\'system\'',
        ),
        _isp.ColumnDefinition(
          name: 'notifyInterviewComplete',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'notifyDailyReminder',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'notifyWeeklySummary',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'notifyRecommendations',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'defaultDurationMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '20',
        ),
        _isp.ColumnDefinition(
          name: 'preferredLanguage',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'en\'',
        ),
        _isp.ColumnDefinition(
          name: 'allowAiProcessing',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'user_settings_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_settings_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_skill',
      dartName: 'UserSkill',
      schema: 'public',
      module: 'interviewx',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'level',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:Difficulty',
          columnDefault: '\'beginner\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'user_skill_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_skill_owner_name_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'name',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ipk33df5.ActivityLog) {
      return _ipk33df5.ActivityLog.fromJson(data) as T;
    }
    if (t == _itd65fk1.AiUsageLog) {
      return _itd65fk1.AiUsageLog.fromJson(data) as T;
    }
    if (t == _iqj9lmlw.AnswerEvaluation) {
      return _iqj9lmlw.AnswerEvaluation.fromJson(data) as T;
    }
    if (t == _ip1vhxmg.AppNotification) {
      return _ip1vhxmg.AppNotification.fromJson(data) as T;
    }
    if (t == _immb77v6.AppUserProfile) {
      return _immb77v6.AppUserProfile.fromJson(data) as T;
    }
    if (t == _ikuv4l70.BookmarkedQuestion) {
      return _ikuv4l70.BookmarkedQuestion.fromJson(data) as T;
    }
    if (t == _iwux8vo8.CodingChallenge) {
      return _iwux8vo8.CodingChallenge.fromJson(data) as T;
    }
    if (t == _ikbze85c.CodingSubmission) {
      return _ikbze85c.CodingSubmission.fromJson(data) as T;
    }
    if (t == _ioauwl34.CodingTestCase) {
      return _ioauwl34.CodingTestCase.fromJson(data) as T;
    }
    if (t == _ib5dqv9v.AccountInfo) {
      return _ib5dqv9v.AccountInfo.fromJson(data) as T;
    }
    if (t == _i8pa7jax.ActivityItem) {
      return _i8pa7jax.ActivityItem.fromJson(data) as T;
    }
    if (t == _i7kjma8y.AdminOverview) {
      return _i7kjma8y.AdminOverview.fromJson(data) as T;
    }
    if (t == _imkeosyn.AdminReportPage) {
      return _imkeosyn.AdminReportPage.fromJson(data) as T;
    }
    if (t == _it8jc2t6.AdminReportRow) {
      return _it8jc2t6.AdminReportRow.fromJson(data) as T;
    }
    if (t == _i7f2lxcn.AdminUserPage) {
      return _i7f2lxcn.AdminUserPage.fromJson(data) as T;
    }
    if (t == _it7ijy4z.AdminUserRow) {
      return _it7ijy4z.AdminUserRow.fromJson(data) as T;
    }
    if (t == _i8gebmi8.AiStatus) {
      return _i8gebmi8.AiStatus.fromJson(data) as T;
    }
    if (t == _i5bxlsqe.AnalyticsData) {
      return _i5bxlsqe.AnalyticsData.fromJson(data) as T;
    }
    if (t == _i2bomax4.AppException) {
      return _i2bomax4.AppException.fromJson(data) as T;
    }
    if (t == _iihme19a.CoachPlan) {
      return _iihme19a.CoachPlan.fromJson(data) as T;
    }
    if (t == _ijamtf7r.CodingCaseResult) {
      return _ijamtf7r.CodingCaseResult.fromJson(data) as T;
    }
    if (t == _iz708bvu.CodingChallengeView) {
      return _iz708bvu.CodingChallengeView.fromJson(data) as T;
    }
    if (t == _i4n73mny.CodingRunResult) {
      return _i4n73mny.CodingRunResult.fromJson(data) as T;
    }
    if (t == _ih6wusla.CodingStatus) {
      return _ih6wusla.CodingStatus.fromJson(data) as T;
    }
    if (t == _ibjzjcoi.DashboardData) {
      return _ibjzjcoi.DashboardData.fromJson(data) as T;
    }
    if (t == _iplfbp5i.DashboardStats) {
      return _iplfbp5i.DashboardStats.fromJson(data) as T;
    }
    if (t == _ivbrwnxf.HistoryItem) {
      return _ivbrwnxf.HistoryItem.fromJson(data) as T;
    }
    if (t == _iiukodyv.HistoryPage) {
      return _iiukodyv.HistoryPage.fromJson(data) as T;
    }
    if (t == _idd2grlg.InterviewConfig) {
      return _idd2grlg.InterviewConfig.fromJson(data) as T;
    }
    if (t == _i2vig9w8.InterviewSummary) {
      return _i2vig9w8.InterviewSummary.fromJson(data) as T;
    }
    if (t == _ifzlf0aj.InterviewView) {
      return _ifzlf0aj.InterviewView.fromJson(data) as T;
    }
    if (t == _i8sr7u9h.JobDescriptionAnalysis) {
      return _i8sr7u9h.JobDescriptionAnalysis.fromJson(data) as T;
    }
    if (t == _ihdebs4p.MyProfile) {
      return _ihdebs4p.MyProfile.fromJson(data) as T;
    }
    if (t == _i1z9j9vm.NotificationPage) {
      return _i1z9j9vm.NotificationPage.fromJson(data) as T;
    }
    if (t == _i6u6eovr.ProfileUpdateRequest) {
      return _i6u6eovr.ProfileUpdateRequest.fromJson(data) as T;
    }
    if (t == _iu4q6uiz.ProgressPoint) {
      return _iu4q6uiz.ProgressPoint.fromJson(data) as T;
    }
    if (t == _i1yykhds.QuestionBankItem) {
      return _i1yykhds.QuestionBankItem.fromJson(data) as T;
    }
    if (t == _i521dlcu.QuestionBankPage) {
      return _i521dlcu.QuestionBankPage.fromJson(data) as T;
    }
    if (t == _it35s6ah.ReportItem) {
      return _it35s6ah.ReportItem.fromJson(data) as T;
    }
    if (t == _i4fyhh1g.ReportView) {
      return _i4fyhh1g.ReportView.fromJson(data) as T;
    }
    if (t == _i52b4g8y.ResumeView) {
      return _i52b4g8y.ResumeView.fromJson(data) as T;
    }
    if (t == _i1tgoznq.ScoreBucket) {
      return _i1tgoznq.ScoreBucket.fromJson(data) as T;
    }
    if (t == _ivq54fxl.SettingsUpdateRequest) {
      return _ivq54fxl.SettingsUpdateRequest.fromJson(data) as T;
    }
    if (t == _iolsye6h.SkillInput) {
      return _iolsye6h.SkillInput.fromJson(data) as T;
    }
    if (t == _is7rz342.TopicStat) {
      return _is7rz342.TopicStat.fromJson(data) as T;
    }
    if (t == _icvu4qwl.AiTask) {
      return _icvu4qwl.AiTask.fromJson(data) as T;
    }
    if (t == _ih7ar1dl.AnalyticsRange) {
      return _ih7ar1dl.AnalyticsRange.fromJson(data) as T;
    }
    if (t == _ibll8m77.AnswerInputMode) {
      return _ibll8m77.AnswerInputMode.fromJson(data) as T;
    }
    if (t == _icgym6xw.AnswerMode) {
      return _icgym6xw.AnswerMode.fromJson(data) as T;
    }
    if (t == _ivdjcbga.ContentSource) {
      return _ivdjcbga.ContentSource.fromJson(data) as T;
    }
    if (t == _itkyyl7m.Difficulty) {
      return _itkyyl7m.Difficulty.fromJson(data) as T;
    }
    if (t == _iowv47ym.ExecutionMode) {
      return _iowv47ym.ExecutionMode.fromJson(data) as T;
    }
    if (t == _is783gn9.ExperienceLevel) {
      return _is783gn9.ExperienceLevel.fromJson(data) as T;
    }
    if (t == _iw5mo7a6.HistorySort) {
      return _iw5mo7a6.HistorySort.fromJson(data) as T;
    }
    if (t == _i2cc49ku.InterviewType) {
      return _i2cc49ku.InterviewType.fromJson(data) as T;
    }
    if (t == _ivjbs79x.NotificationKind) {
      return _ivjbs79x.NotificationKind.fromJson(data) as T;
    }
    if (t == _i1jwn7ia.QuestionCategory) {
      return _i1jwn7ia.QuestionCategory.fromJson(data) as T;
    }
    if (t == _in356scn.RecommendationKind) {
      return _in356scn.RecommendationKind.fromJson(data) as T;
    }
    if (t == _itpjy78q.SessionStatus) {
      return _itpjy78q.SessionStatus.fromJson(data) as T;
    }
    if (t == _iw6m0r5b.SubmissionStatus) {
      return _iw6m0r5b.SubmissionStatus.fromJson(data) as T;
    }
    if (t == _ilc1srru.ThemePreference) {
      return _ilc1srru.ThemePreference.fromJson(data) as T;
    }
    if (t == _iez5w9yk.UserRole) {
      return _iez5w9yk.UserRole.fromJson(data) as T;
    }
    if (t == _ix4ig0iz.InterviewAnswer) {
      return _ix4ig0iz.InterviewAnswer.fromJson(data) as T;
    }
    if (t == _i8k6iyqo.InterviewQuestion) {
      return _i8k6iyqo.InterviewQuestion.fromJson(data) as T;
    }
    if (t == _ims23fcp.InterviewReport) {
      return _ims23fcp.InterviewReport.fromJson(data) as T;
    }
    if (t == _i9n1b78p.InterviewSession) {
      return _i9n1b78p.InterviewSession.fromJson(data) as T;
    }
    if (t == _i9f3efp3.LearningRecommendation) {
      return _i9f3efp3.LearningRecommendation.fromJson(data) as T;
    }
    if (t == _idrwckqi.QuestionBank) {
      return _idrwckqi.QuestionBank.fromJson(data) as T;
    }
    if (t == _ifzpz3mv.ResumeAnalysis) {
      return _ifzpz3mv.ResumeAnalysis.fromJson(data) as T;
    }
    if (t == _i4uu234l.ResumeRecord) {
      return _i4uu234l.ResumeRecord.fromJson(data) as T;
    }
    if (t == _iy88a0nt.UserSettings) {
      return _iy88a0nt.UserSettings.fromJson(data) as T;
    }
    if (t == _i1llxlg0.UserSkill) {
      return _i1llxlg0.UserSkill.fromJson(data) as T;
    }
    if (t == _is.getType<_ipk33df5.ActivityLog?>()) {
      return (data != null ? _ipk33df5.ActivityLog.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_itd65fk1.AiUsageLog?>()) {
      return (data != null ? _itd65fk1.AiUsageLog.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iqj9lmlw.AnswerEvaluation?>()) {
      return (data != null ? _iqj9lmlw.AnswerEvaluation.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ip1vhxmg.AppNotification?>()) {
      return (data != null ? _ip1vhxmg.AppNotification.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_immb77v6.AppUserProfile?>()) {
      return (data != null ? _immb77v6.AppUserProfile.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ikuv4l70.BookmarkedQuestion?>()) {
      return (data != null ? _ikuv4l70.BookmarkedQuestion.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iwux8vo8.CodingChallenge?>()) {
      return (data != null ? _iwux8vo8.CodingChallenge.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ikbze85c.CodingSubmission?>()) {
      return (data != null ? _ikbze85c.CodingSubmission.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ioauwl34.CodingTestCase?>()) {
      return (data != null ? _ioauwl34.CodingTestCase.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ib5dqv9v.AccountInfo?>()) {
      return (data != null ? _ib5dqv9v.AccountInfo.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i8pa7jax.ActivityItem?>()) {
      return (data != null ? _i8pa7jax.ActivityItem.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i7kjma8y.AdminOverview?>()) {
      return (data != null ? _i7kjma8y.AdminOverview.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_imkeosyn.AdminReportPage?>()) {
      return (data != null ? _imkeosyn.AdminReportPage.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_it8jc2t6.AdminReportRow?>()) {
      return (data != null ? _it8jc2t6.AdminReportRow.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i7f2lxcn.AdminUserPage?>()) {
      return (data != null ? _i7f2lxcn.AdminUserPage.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_it7ijy4z.AdminUserRow?>()) {
      return (data != null ? _it7ijy4z.AdminUserRow.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i8gebmi8.AiStatus?>()) {
      return (data != null ? _i8gebmi8.AiStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i5bxlsqe.AnalyticsData?>()) {
      return (data != null ? _i5bxlsqe.AnalyticsData.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i2bomax4.AppException?>()) {
      return (data != null ? _i2bomax4.AppException.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iihme19a.CoachPlan?>()) {
      return (data != null ? _iihme19a.CoachPlan.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijamtf7r.CodingCaseResult?>()) {
      return (data != null ? _ijamtf7r.CodingCaseResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iz708bvu.CodingChallengeView?>()) {
      return (data != null
              ? _iz708bvu.CodingChallengeView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i4n73mny.CodingRunResult?>()) {
      return (data != null ? _i4n73mny.CodingRunResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ih6wusla.CodingStatus?>()) {
      return (data != null ? _ih6wusla.CodingStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ibjzjcoi.DashboardData?>()) {
      return (data != null ? _ibjzjcoi.DashboardData.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iplfbp5i.DashboardStats?>()) {
      return (data != null ? _iplfbp5i.DashboardStats.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ivbrwnxf.HistoryItem?>()) {
      return (data != null ? _ivbrwnxf.HistoryItem.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iiukodyv.HistoryPage?>()) {
      return (data != null ? _iiukodyv.HistoryPage.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_idd2grlg.InterviewConfig?>()) {
      return (data != null ? _idd2grlg.InterviewConfig.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i2vig9w8.InterviewSummary?>()) {
      return (data != null ? _i2vig9w8.InterviewSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ifzlf0aj.InterviewView?>()) {
      return (data != null ? _ifzlf0aj.InterviewView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i8sr7u9h.JobDescriptionAnalysis?>()) {
      return (data != null
              ? _i8sr7u9h.JobDescriptionAnalysis.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ihdebs4p.MyProfile?>()) {
      return (data != null ? _ihdebs4p.MyProfile.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i1z9j9vm.NotificationPage?>()) {
      return (data != null ? _i1z9j9vm.NotificationPage.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i6u6eovr.ProfileUpdateRequest?>()) {
      return (data != null
              ? _i6u6eovr.ProfileUpdateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iu4q6uiz.ProgressPoint?>()) {
      return (data != null ? _iu4q6uiz.ProgressPoint.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i1yykhds.QuestionBankItem?>()) {
      return (data != null ? _i1yykhds.QuestionBankItem.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i521dlcu.QuestionBankPage?>()) {
      return (data != null ? _i521dlcu.QuestionBankPage.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_it35s6ah.ReportItem?>()) {
      return (data != null ? _it35s6ah.ReportItem.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i4fyhh1g.ReportView?>()) {
      return (data != null ? _i4fyhh1g.ReportView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i52b4g8y.ResumeView?>()) {
      return (data != null ? _i52b4g8y.ResumeView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i1tgoznq.ScoreBucket?>()) {
      return (data != null ? _i1tgoznq.ScoreBucket.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ivq54fxl.SettingsUpdateRequest?>()) {
      return (data != null
              ? _ivq54fxl.SettingsUpdateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iolsye6h.SkillInput?>()) {
      return (data != null ? _iolsye6h.SkillInput.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_is7rz342.TopicStat?>()) {
      return (data != null ? _is7rz342.TopicStat.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_icvu4qwl.AiTask?>()) {
      return (data != null ? _icvu4qwl.AiTask.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ih7ar1dl.AnalyticsRange?>()) {
      return (data != null ? _ih7ar1dl.AnalyticsRange.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ibll8m77.AnswerInputMode?>()) {
      return (data != null ? _ibll8m77.AnswerInputMode.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_icgym6xw.AnswerMode?>()) {
      return (data != null ? _icgym6xw.AnswerMode.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ivdjcbga.ContentSource?>()) {
      return (data != null ? _ivdjcbga.ContentSource.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_itkyyl7m.Difficulty?>()) {
      return (data != null ? _itkyyl7m.Difficulty.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iowv47ym.ExecutionMode?>()) {
      return (data != null ? _iowv47ym.ExecutionMode.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_is783gn9.ExperienceLevel?>()) {
      return (data != null ? _is783gn9.ExperienceLevel.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iw5mo7a6.HistorySort?>()) {
      return (data != null ? _iw5mo7a6.HistorySort.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i2cc49ku.InterviewType?>()) {
      return (data != null ? _i2cc49ku.InterviewType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ivjbs79x.NotificationKind?>()) {
      return (data != null ? _ivjbs79x.NotificationKind.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i1jwn7ia.QuestionCategory?>()) {
      return (data != null ? _i1jwn7ia.QuestionCategory.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_in356scn.RecommendationKind?>()) {
      return (data != null ? _in356scn.RecommendationKind.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_itpjy78q.SessionStatus?>()) {
      return (data != null ? _itpjy78q.SessionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iw6m0r5b.SubmissionStatus?>()) {
      return (data != null ? _iw6m0r5b.SubmissionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ilc1srru.ThemePreference?>()) {
      return (data != null ? _ilc1srru.ThemePreference.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iez5w9yk.UserRole?>()) {
      return (data != null ? _iez5w9yk.UserRole.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ix4ig0iz.InterviewAnswer?>()) {
      return (data != null ? _ix4ig0iz.InterviewAnswer.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i8k6iyqo.InterviewQuestion?>()) {
      return (data != null ? _i8k6iyqo.InterviewQuestion.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ims23fcp.InterviewReport?>()) {
      return (data != null ? _ims23fcp.InterviewReport.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i9n1b78p.InterviewSession?>()) {
      return (data != null ? _i9n1b78p.InterviewSession.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i9f3efp3.LearningRecommendation?>()) {
      return (data != null
              ? _i9f3efp3.LearningRecommendation.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_idrwckqi.QuestionBank?>()) {
      return (data != null ? _idrwckqi.QuestionBank.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ifzpz3mv.ResumeAnalysis?>()) {
      return (data != null ? _ifzpz3mv.ResumeAnalysis.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4uu234l.ResumeRecord?>()) {
      return (data != null ? _i4uu234l.ResumeRecord.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iy88a0nt.UserSettings?>()) {
      return (data != null ? _iy88a0nt.UserSettings.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i1llxlg0.UserSkill?>()) {
      return (data != null ? _i1llxlg0.UserSkill.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    if (t == List<_ioauwl34.CodingTestCase>) {
      return (data as List)
              .map((e) => deserialize<_ioauwl34.CodingTestCase>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_ioauwl34.CodingTestCase>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_ioauwl34.CodingTestCase>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    if (t == List<_it8jc2t6.AdminReportRow>) {
      return (data as List)
              .map((e) => deserialize<_it8jc2t6.AdminReportRow>(e))
              .toList()
          as T;
    }
    if (t == List<_it7ijy4z.AdminUserRow>) {
      return (data as List)
              .map((e) => deserialize<_it7ijy4z.AdminUserRow>(e))
              .toList()
          as T;
    }
    if (t == List<_iu4q6uiz.ProgressPoint>) {
      return (data as List)
              .map((e) => deserialize<_iu4q6uiz.ProgressPoint>(e))
              .toList()
          as T;
    }
    if (t == List<_i1tgoznq.ScoreBucket>) {
      return (data as List)
              .map((e) => deserialize<_i1tgoznq.ScoreBucket>(e))
              .toList()
          as T;
    }
    if (t == List<_is7rz342.TopicStat>) {
      return (data as List)
              .map((e) => deserialize<_is7rz342.TopicStat>(e))
              .toList()
          as T;
    }
    if (t == Map<String, double>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<double>(v)),
          )
          as T;
    }
    if (t == List<_i9f3efp3.LearningRecommendation>) {
      return (data as List)
              .map((e) => deserialize<_i9f3efp3.LearningRecommendation>(e))
              .toList()
          as T;
    }
    if (t == List<_i1yykhds.QuestionBankItem>) {
      return (data as List)
              .map((e) => deserialize<_i1yykhds.QuestionBankItem>(e))
              .toList()
          as T;
    }
    if (t == List<_ijamtf7r.CodingCaseResult>) {
      return (data as List)
              .map((e) => deserialize<_ijamtf7r.CodingCaseResult>(e))
              .toList()
          as T;
    }
    if (t == List<_i2vig9w8.InterviewSummary>) {
      return (data as List)
              .map((e) => deserialize<_i2vig9w8.InterviewSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_i8pa7jax.ActivityItem>) {
      return (data as List)
              .map((e) => deserialize<_i8pa7jax.ActivityItem>(e))
              .toList()
          as T;
    }
    if (t == List<_ivbrwnxf.HistoryItem>) {
      return (data as List)
              .map((e) => deserialize<_ivbrwnxf.HistoryItem>(e))
              .toList()
          as T;
    }
    if (t == List<_i8k6iyqo.InterviewQuestion>) {
      return (data as List)
              .map((e) => deserialize<_i8k6iyqo.InterviewQuestion>(e))
              .toList()
          as T;
    }
    if (t == List<_ix4ig0iz.InterviewAnswer>) {
      return (data as List)
              .map((e) => deserialize<_ix4ig0iz.InterviewAnswer>(e))
              .toList()
          as T;
    }
    if (t == List<_i1llxlg0.UserSkill>) {
      return (data as List)
              .map((e) => deserialize<_i1llxlg0.UserSkill>(e))
              .toList()
          as T;
    }
    if (t == List<_ip1vhxmg.AppNotification>) {
      return (data as List)
              .map((e) => deserialize<_ip1vhxmg.AppNotification>(e))
              .toList()
          as T;
    }
    if (t == List<_it35s6ah.ReportItem>) {
      return (data as List)
              .map((e) => deserialize<_it35s6ah.ReportItem>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_id8ggji3.CodingChallengeView>) {
      return (data as List)
              .map((e) => deserialize<_id8ggji3.CodingChallengeView>(e))
              .toList()
          as T;
    }
    if (t == List<_ipoqggxz.CodingSubmission>) {
      return (data as List)
              .map((e) => deserialize<_ipoqggxz.CodingSubmission>(e))
              .toList()
          as T;
    }
    if (t == List<_iadibljo.UserSkill>) {
      return (data as List)
              .map((e) => deserialize<_iadibljo.UserSkill>(e))
              .toList()
          as T;
    }
    if (t == List<_id67s48p.SkillInput>) {
      return (data as List)
              .map((e) => deserialize<_id67s48p.SkillInput>(e))
              .toList()
          as T;
    }
    if (t == List<_i00rhbns.QuestionBank>) {
      return (data as List)
              .map((e) => deserialize<_i00rhbns.QuestionBank>(e))
              .toList()
          as T;
    }
    if (t == List<_ik9czh5a.ResumeView>) {
      return (data as List)
              .map((e) => deserialize<_ik9czh5a.ResumeView>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ipk33df5.ActivityLog => 'ActivityLog',
      _itd65fk1.AiUsageLog => 'AiUsageLog',
      _iqj9lmlw.AnswerEvaluation => 'AnswerEvaluation',
      _ip1vhxmg.AppNotification => 'AppNotification',
      _immb77v6.AppUserProfile => 'AppUserProfile',
      _ikuv4l70.BookmarkedQuestion => 'BookmarkedQuestion',
      _iwux8vo8.CodingChallenge => 'CodingChallenge',
      _ikbze85c.CodingSubmission => 'CodingSubmission',
      _ioauwl34.CodingTestCase => 'CodingTestCase',
      _ib5dqv9v.AccountInfo => 'AccountInfo',
      _i8pa7jax.ActivityItem => 'ActivityItem',
      _i7kjma8y.AdminOverview => 'AdminOverview',
      _imkeosyn.AdminReportPage => 'AdminReportPage',
      _it8jc2t6.AdminReportRow => 'AdminReportRow',
      _i7f2lxcn.AdminUserPage => 'AdminUserPage',
      _it7ijy4z.AdminUserRow => 'AdminUserRow',
      _i8gebmi8.AiStatus => 'AiStatus',
      _i5bxlsqe.AnalyticsData => 'AnalyticsData',
      _i2bomax4.AppException => 'AppException',
      _iihme19a.CoachPlan => 'CoachPlan',
      _ijamtf7r.CodingCaseResult => 'CodingCaseResult',
      _iz708bvu.CodingChallengeView => 'CodingChallengeView',
      _i4n73mny.CodingRunResult => 'CodingRunResult',
      _ih6wusla.CodingStatus => 'CodingStatus',
      _ibjzjcoi.DashboardData => 'DashboardData',
      _iplfbp5i.DashboardStats => 'DashboardStats',
      _ivbrwnxf.HistoryItem => 'HistoryItem',
      _iiukodyv.HistoryPage => 'HistoryPage',
      _idd2grlg.InterviewConfig => 'InterviewConfig',
      _i2vig9w8.InterviewSummary => 'InterviewSummary',
      _ifzlf0aj.InterviewView => 'InterviewView',
      _i8sr7u9h.JobDescriptionAnalysis => 'JobDescriptionAnalysis',
      _ihdebs4p.MyProfile => 'MyProfile',
      _i1z9j9vm.NotificationPage => 'NotificationPage',
      _i6u6eovr.ProfileUpdateRequest => 'ProfileUpdateRequest',
      _iu4q6uiz.ProgressPoint => 'ProgressPoint',
      _i1yykhds.QuestionBankItem => 'QuestionBankItem',
      _i521dlcu.QuestionBankPage => 'QuestionBankPage',
      _it35s6ah.ReportItem => 'ReportItem',
      _i4fyhh1g.ReportView => 'ReportView',
      _i52b4g8y.ResumeView => 'ResumeView',
      _i1tgoznq.ScoreBucket => 'ScoreBucket',
      _ivq54fxl.SettingsUpdateRequest => 'SettingsUpdateRequest',
      _iolsye6h.SkillInput => 'SkillInput',
      _is7rz342.TopicStat => 'TopicStat',
      _icvu4qwl.AiTask => 'AiTask',
      _ih7ar1dl.AnalyticsRange => 'AnalyticsRange',
      _ibll8m77.AnswerInputMode => 'AnswerInputMode',
      _icgym6xw.AnswerMode => 'AnswerMode',
      _ivdjcbga.ContentSource => 'ContentSource',
      _itkyyl7m.Difficulty => 'Difficulty',
      _iowv47ym.ExecutionMode => 'ExecutionMode',
      _is783gn9.ExperienceLevel => 'ExperienceLevel',
      _iw5mo7a6.HistorySort => 'HistorySort',
      _i2cc49ku.InterviewType => 'InterviewType',
      _ivjbs79x.NotificationKind => 'NotificationKind',
      _i1jwn7ia.QuestionCategory => 'QuestionCategory',
      _in356scn.RecommendationKind => 'RecommendationKind',
      _itpjy78q.SessionStatus => 'SessionStatus',
      _iw6m0r5b.SubmissionStatus => 'SubmissionStatus',
      _ilc1srru.ThemePreference => 'ThemePreference',
      _iez5w9yk.UserRole => 'UserRole',
      _ix4ig0iz.InterviewAnswer => 'InterviewAnswer',
      _i8k6iyqo.InterviewQuestion => 'InterviewQuestion',
      _ims23fcp.InterviewReport => 'InterviewReport',
      _i9n1b78p.InterviewSession => 'InterviewSession',
      _i9f3efp3.LearningRecommendation => 'LearningRecommendation',
      _idrwckqi.QuestionBank => 'QuestionBank',
      _ifzpz3mv.ResumeAnalysis => 'ResumeAnalysis',
      _i4uu234l.ResumeRecord => 'ResumeRecord',
      _iy88a0nt.UserSettings => 'UserSettings',
      _i1llxlg0.UserSkill => 'UserSkill',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('interviewx.', '');
    }

    switch (data) {
      case _ipk33df5.ActivityLog():
        return 'ActivityLog';
      case _itd65fk1.AiUsageLog():
        return 'AiUsageLog';
      case _iqj9lmlw.AnswerEvaluation():
        return 'AnswerEvaluation';
      case _ip1vhxmg.AppNotification():
        return 'AppNotification';
      case _immb77v6.AppUserProfile():
        return 'AppUserProfile';
      case _ikuv4l70.BookmarkedQuestion():
        return 'BookmarkedQuestion';
      case _iwux8vo8.CodingChallenge():
        return 'CodingChallenge';
      case _ikbze85c.CodingSubmission():
        return 'CodingSubmission';
      case _ioauwl34.CodingTestCase():
        return 'CodingTestCase';
      case _ib5dqv9v.AccountInfo():
        return 'AccountInfo';
      case _i8pa7jax.ActivityItem():
        return 'ActivityItem';
      case _i7kjma8y.AdminOverview():
        return 'AdminOverview';
      case _imkeosyn.AdminReportPage():
        return 'AdminReportPage';
      case _it8jc2t6.AdminReportRow():
        return 'AdminReportRow';
      case _i7f2lxcn.AdminUserPage():
        return 'AdminUserPage';
      case _it7ijy4z.AdminUserRow():
        return 'AdminUserRow';
      case _i8gebmi8.AiStatus():
        return 'AiStatus';
      case _i5bxlsqe.AnalyticsData():
        return 'AnalyticsData';
      case _i2bomax4.AppException():
        return 'AppException';
      case _iihme19a.CoachPlan():
        return 'CoachPlan';
      case _ijamtf7r.CodingCaseResult():
        return 'CodingCaseResult';
      case _iz708bvu.CodingChallengeView():
        return 'CodingChallengeView';
      case _i4n73mny.CodingRunResult():
        return 'CodingRunResult';
      case _ih6wusla.CodingStatus():
        return 'CodingStatus';
      case _ibjzjcoi.DashboardData():
        return 'DashboardData';
      case _iplfbp5i.DashboardStats():
        return 'DashboardStats';
      case _ivbrwnxf.HistoryItem():
        return 'HistoryItem';
      case _iiukodyv.HistoryPage():
        return 'HistoryPage';
      case _idd2grlg.InterviewConfig():
        return 'InterviewConfig';
      case _i2vig9w8.InterviewSummary():
        return 'InterviewSummary';
      case _ifzlf0aj.InterviewView():
        return 'InterviewView';
      case _i8sr7u9h.JobDescriptionAnalysis():
        return 'JobDescriptionAnalysis';
      case _ihdebs4p.MyProfile():
        return 'MyProfile';
      case _i1z9j9vm.NotificationPage():
        return 'NotificationPage';
      case _i6u6eovr.ProfileUpdateRequest():
        return 'ProfileUpdateRequest';
      case _iu4q6uiz.ProgressPoint():
        return 'ProgressPoint';
      case _i1yykhds.QuestionBankItem():
        return 'QuestionBankItem';
      case _i521dlcu.QuestionBankPage():
        return 'QuestionBankPage';
      case _it35s6ah.ReportItem():
        return 'ReportItem';
      case _i4fyhh1g.ReportView():
        return 'ReportView';
      case _i52b4g8y.ResumeView():
        return 'ResumeView';
      case _i1tgoznq.ScoreBucket():
        return 'ScoreBucket';
      case _ivq54fxl.SettingsUpdateRequest():
        return 'SettingsUpdateRequest';
      case _iolsye6h.SkillInput():
        return 'SkillInput';
      case _is7rz342.TopicStat():
        return 'TopicStat';
      case _icvu4qwl.AiTask():
        return 'AiTask';
      case _ih7ar1dl.AnalyticsRange():
        return 'AnalyticsRange';
      case _ibll8m77.AnswerInputMode():
        return 'AnswerInputMode';
      case _icgym6xw.AnswerMode():
        return 'AnswerMode';
      case _ivdjcbga.ContentSource():
        return 'ContentSource';
      case _itkyyl7m.Difficulty():
        return 'Difficulty';
      case _iowv47ym.ExecutionMode():
        return 'ExecutionMode';
      case _is783gn9.ExperienceLevel():
        return 'ExperienceLevel';
      case _iw5mo7a6.HistorySort():
        return 'HistorySort';
      case _i2cc49ku.InterviewType():
        return 'InterviewType';
      case _ivjbs79x.NotificationKind():
        return 'NotificationKind';
      case _i1jwn7ia.QuestionCategory():
        return 'QuestionCategory';
      case _in356scn.RecommendationKind():
        return 'RecommendationKind';
      case _itpjy78q.SessionStatus():
        return 'SessionStatus';
      case _iw6m0r5b.SubmissionStatus():
        return 'SubmissionStatus';
      case _ilc1srru.ThemePreference():
        return 'ThemePreference';
      case _iez5w9yk.UserRole():
        return 'UserRole';
      case _ix4ig0iz.InterviewAnswer():
        return 'InterviewAnswer';
      case _i8k6iyqo.InterviewQuestion():
        return 'InterviewQuestion';
      case _ims23fcp.InterviewReport():
        return 'InterviewReport';
      case _i9n1b78p.InterviewSession():
        return 'InterviewSession';
      case _i9f3efp3.LearningRecommendation():
        return 'LearningRecommendation';
      case _idrwckqi.QuestionBank():
        return 'QuestionBank';
      case _ifzpz3mv.ResumeAnalysis():
        return 'ResumeAnalysis';
      case _i4uu234l.ResumeRecord():
        return 'ResumeRecord';
      case _iy88a0nt.UserSettings():
        return 'UserSettings';
      case _i1llxlg0.UserSkill():
        return 'UserSkill';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'ActivityLog') {
      return deserialize<_ipk33df5.ActivityLog>(data['data']);
    }
    if (dataClassName == 'AiUsageLog') {
      return deserialize<_itd65fk1.AiUsageLog>(data['data']);
    }
    if (dataClassName == 'AnswerEvaluation') {
      return deserialize<_iqj9lmlw.AnswerEvaluation>(data['data']);
    }
    if (dataClassName == 'AppNotification') {
      return deserialize<_ip1vhxmg.AppNotification>(data['data']);
    }
    if (dataClassName == 'AppUserProfile') {
      return deserialize<_immb77v6.AppUserProfile>(data['data']);
    }
    if (dataClassName == 'BookmarkedQuestion') {
      return deserialize<_ikuv4l70.BookmarkedQuestion>(data['data']);
    }
    if (dataClassName == 'CodingChallenge') {
      return deserialize<_iwux8vo8.CodingChallenge>(data['data']);
    }
    if (dataClassName == 'CodingSubmission') {
      return deserialize<_ikbze85c.CodingSubmission>(data['data']);
    }
    if (dataClassName == 'CodingTestCase') {
      return deserialize<_ioauwl34.CodingTestCase>(data['data']);
    }
    if (dataClassName == 'AccountInfo') {
      return deserialize<_ib5dqv9v.AccountInfo>(data['data']);
    }
    if (dataClassName == 'ActivityItem') {
      return deserialize<_i8pa7jax.ActivityItem>(data['data']);
    }
    if (dataClassName == 'AdminOverview') {
      return deserialize<_i7kjma8y.AdminOverview>(data['data']);
    }
    if (dataClassName == 'AdminReportPage') {
      return deserialize<_imkeosyn.AdminReportPage>(data['data']);
    }
    if (dataClassName == 'AdminReportRow') {
      return deserialize<_it8jc2t6.AdminReportRow>(data['data']);
    }
    if (dataClassName == 'AdminUserPage') {
      return deserialize<_i7f2lxcn.AdminUserPage>(data['data']);
    }
    if (dataClassName == 'AdminUserRow') {
      return deserialize<_it7ijy4z.AdminUserRow>(data['data']);
    }
    if (dataClassName == 'AiStatus') {
      return deserialize<_i8gebmi8.AiStatus>(data['data']);
    }
    if (dataClassName == 'AnalyticsData') {
      return deserialize<_i5bxlsqe.AnalyticsData>(data['data']);
    }
    if (dataClassName == 'AppException') {
      return deserialize<_i2bomax4.AppException>(data['data']);
    }
    if (dataClassName == 'CoachPlan') {
      return deserialize<_iihme19a.CoachPlan>(data['data']);
    }
    if (dataClassName == 'CodingCaseResult') {
      return deserialize<_ijamtf7r.CodingCaseResult>(data['data']);
    }
    if (dataClassName == 'CodingChallengeView') {
      return deserialize<_iz708bvu.CodingChallengeView>(data['data']);
    }
    if (dataClassName == 'CodingRunResult') {
      return deserialize<_i4n73mny.CodingRunResult>(data['data']);
    }
    if (dataClassName == 'CodingStatus') {
      return deserialize<_ih6wusla.CodingStatus>(data['data']);
    }
    if (dataClassName == 'DashboardData') {
      return deserialize<_ibjzjcoi.DashboardData>(data['data']);
    }
    if (dataClassName == 'DashboardStats') {
      return deserialize<_iplfbp5i.DashboardStats>(data['data']);
    }
    if (dataClassName == 'HistoryItem') {
      return deserialize<_ivbrwnxf.HistoryItem>(data['data']);
    }
    if (dataClassName == 'HistoryPage') {
      return deserialize<_iiukodyv.HistoryPage>(data['data']);
    }
    if (dataClassName == 'InterviewConfig') {
      return deserialize<_idd2grlg.InterviewConfig>(data['data']);
    }
    if (dataClassName == 'InterviewSummary') {
      return deserialize<_i2vig9w8.InterviewSummary>(data['data']);
    }
    if (dataClassName == 'InterviewView') {
      return deserialize<_ifzlf0aj.InterviewView>(data['data']);
    }
    if (dataClassName == 'JobDescriptionAnalysis') {
      return deserialize<_i8sr7u9h.JobDescriptionAnalysis>(data['data']);
    }
    if (dataClassName == 'MyProfile') {
      return deserialize<_ihdebs4p.MyProfile>(data['data']);
    }
    if (dataClassName == 'NotificationPage') {
      return deserialize<_i1z9j9vm.NotificationPage>(data['data']);
    }
    if (dataClassName == 'ProfileUpdateRequest') {
      return deserialize<_i6u6eovr.ProfileUpdateRequest>(data['data']);
    }
    if (dataClassName == 'ProgressPoint') {
      return deserialize<_iu4q6uiz.ProgressPoint>(data['data']);
    }
    if (dataClassName == 'QuestionBankItem') {
      return deserialize<_i1yykhds.QuestionBankItem>(data['data']);
    }
    if (dataClassName == 'QuestionBankPage') {
      return deserialize<_i521dlcu.QuestionBankPage>(data['data']);
    }
    if (dataClassName == 'ReportItem') {
      return deserialize<_it35s6ah.ReportItem>(data['data']);
    }
    if (dataClassName == 'ReportView') {
      return deserialize<_i4fyhh1g.ReportView>(data['data']);
    }
    if (dataClassName == 'ResumeView') {
      return deserialize<_i52b4g8y.ResumeView>(data['data']);
    }
    if (dataClassName == 'ScoreBucket') {
      return deserialize<_i1tgoznq.ScoreBucket>(data['data']);
    }
    if (dataClassName == 'SettingsUpdateRequest') {
      return deserialize<_ivq54fxl.SettingsUpdateRequest>(data['data']);
    }
    if (dataClassName == 'SkillInput') {
      return deserialize<_iolsye6h.SkillInput>(data['data']);
    }
    if (dataClassName == 'TopicStat') {
      return deserialize<_is7rz342.TopicStat>(data['data']);
    }
    if (dataClassName == 'AiTask') {
      return deserialize<_icvu4qwl.AiTask>(data['data']);
    }
    if (dataClassName == 'AnalyticsRange') {
      return deserialize<_ih7ar1dl.AnalyticsRange>(data['data']);
    }
    if (dataClassName == 'AnswerInputMode') {
      return deserialize<_ibll8m77.AnswerInputMode>(data['data']);
    }
    if (dataClassName == 'AnswerMode') {
      return deserialize<_icgym6xw.AnswerMode>(data['data']);
    }
    if (dataClassName == 'ContentSource') {
      return deserialize<_ivdjcbga.ContentSource>(data['data']);
    }
    if (dataClassName == 'Difficulty') {
      return deserialize<_itkyyl7m.Difficulty>(data['data']);
    }
    if (dataClassName == 'ExecutionMode') {
      return deserialize<_iowv47ym.ExecutionMode>(data['data']);
    }
    if (dataClassName == 'ExperienceLevel') {
      return deserialize<_is783gn9.ExperienceLevel>(data['data']);
    }
    if (dataClassName == 'HistorySort') {
      return deserialize<_iw5mo7a6.HistorySort>(data['data']);
    }
    if (dataClassName == 'InterviewType') {
      return deserialize<_i2cc49ku.InterviewType>(data['data']);
    }
    if (dataClassName == 'NotificationKind') {
      return deserialize<_ivjbs79x.NotificationKind>(data['data']);
    }
    if (dataClassName == 'QuestionCategory') {
      return deserialize<_i1jwn7ia.QuestionCategory>(data['data']);
    }
    if (dataClassName == 'RecommendationKind') {
      return deserialize<_in356scn.RecommendationKind>(data['data']);
    }
    if (dataClassName == 'SessionStatus') {
      return deserialize<_itpjy78q.SessionStatus>(data['data']);
    }
    if (dataClassName == 'SubmissionStatus') {
      return deserialize<_iw6m0r5b.SubmissionStatus>(data['data']);
    }
    if (dataClassName == 'ThemePreference') {
      return deserialize<_ilc1srru.ThemePreference>(data['data']);
    }
    if (dataClassName == 'UserRole') {
      return deserialize<_iez5w9yk.UserRole>(data['data']);
    }
    if (dataClassName == 'InterviewAnswer') {
      return deserialize<_ix4ig0iz.InterviewAnswer>(data['data']);
    }
    if (dataClassName == 'InterviewQuestion') {
      return deserialize<_i8k6iyqo.InterviewQuestion>(data['data']);
    }
    if (dataClassName == 'InterviewReport') {
      return deserialize<_ims23fcp.InterviewReport>(data['data']);
    }
    if (dataClassName == 'InterviewSession') {
      return deserialize<_i9n1b78p.InterviewSession>(data['data']);
    }
    if (dataClassName == 'LearningRecommendation') {
      return deserialize<_i9f3efp3.LearningRecommendation>(data['data']);
    }
    if (dataClassName == 'QuestionBank') {
      return deserialize<_idrwckqi.QuestionBank>(data['data']);
    }
    if (dataClassName == 'ResumeAnalysis') {
      return deserialize<_ifzpz3mv.ResumeAnalysis>(data['data']);
    }
    if (dataClassName == 'ResumeRecord') {
      return deserialize<_i4uu234l.ResumeRecord>(data['data']);
    }
    if (dataClassName == 'UserSettings') {
      return deserialize<_iy88a0nt.UserSettings>(data['data']);
    }
    if (dataClassName == 'UserSkill') {
      return deserialize<_i1llxlg0.UserSkill>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('interviewx', this);
    _iacs.Protocol().registerHostProtocol('interviewx', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ipk33df5.ActivityLog:
        return _ipk33df5.ActivityLog.t;
      case _itd65fk1.AiUsageLog:
        return _itd65fk1.AiUsageLog.t;
      case _iqj9lmlw.AnswerEvaluation:
        return _iqj9lmlw.AnswerEvaluation.t;
      case _ip1vhxmg.AppNotification:
        return _ip1vhxmg.AppNotification.t;
      case _immb77v6.AppUserProfile:
        return _immb77v6.AppUserProfile.t;
      case _ikuv4l70.BookmarkedQuestion:
        return _ikuv4l70.BookmarkedQuestion.t;
      case _iwux8vo8.CodingChallenge:
        return _iwux8vo8.CodingChallenge.t;
      case _ikbze85c.CodingSubmission:
        return _ikbze85c.CodingSubmission.t;
      case _ix4ig0iz.InterviewAnswer:
        return _ix4ig0iz.InterviewAnswer.t;
      case _i8k6iyqo.InterviewQuestion:
        return _i8k6iyqo.InterviewQuestion.t;
      case _ims23fcp.InterviewReport:
        return _ims23fcp.InterviewReport.t;
      case _i9n1b78p.InterviewSession:
        return _i9n1b78p.InterviewSession.t;
      case _i9f3efp3.LearningRecommendation:
        return _i9f3efp3.LearningRecommendation.t;
      case _idrwckqi.QuestionBank:
        return _idrwckqi.QuestionBank.t;
      case _ifzpz3mv.ResumeAnalysis:
        return _ifzpz3mv.ResumeAnalysis.t;
      case _i4uu234l.ResumeRecord:
        return _i4uu234l.ResumeRecord.t;
      case _iy88a0nt.UserSettings:
        return _iy88a0nt.UserSettings.t;
      case _i1llxlg0.UserSkill:
        return _i1llxlg0.UserSkill.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'interviewx';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
