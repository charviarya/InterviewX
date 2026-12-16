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
import 'package:interviewx_client/src/protocol/coding_submission.dart'
    as _ienyizlh;
import 'package:interviewx_client/src/protocol/dto/coding_challenge_view.dart'
    as _ies65r9q;
import 'package:interviewx_client/src/protocol/dto/resume_view.dart'
    as _i2laoxwu;
import 'package:interviewx_client/src/protocol/dto/skill_input.dart'
    as _ipibeue6;
import 'package:interviewx_client/src/protocol/question_bank.dart' as _iapg5egq;
import 'package:interviewx_client/src/protocol/user_skill.dart' as _icjsbyu4;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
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
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ipk33df5.ActivityLog>,
          _isc.getType<_itd65fk1.AiUsageLog>,
          _isc.getType<_iqj9lmlw.AnswerEvaluation>,
          _isc.getType<_ip1vhxmg.AppNotification>,
          _isc.getType<_immb77v6.AppUserProfile>,
          _isc.getType<_ikuv4l70.BookmarkedQuestion>,
          _isc.getType<_iwux8vo8.CodingChallenge>,
          _isc.getType<_ikbze85c.CodingSubmission>,
          _isc.getType<_ioauwl34.CodingTestCase>,
          _isc.getType<_ib5dqv9v.AccountInfo>,
          _isc.getType<_i8pa7jax.ActivityItem>,
          _isc.getType<_i7kjma8y.AdminOverview>,
          _isc.getType<_imkeosyn.AdminReportPage>,
          _isc.getType<_it8jc2t6.AdminReportRow>,
          _isc.getType<_i7f2lxcn.AdminUserPage>,
          _isc.getType<_it7ijy4z.AdminUserRow>,
          _isc.getType<_i8gebmi8.AiStatus>,
          _isc.getType<_i5bxlsqe.AnalyticsData>,
          _isc.getType<_i2bomax4.AppException>,
          _isc.getType<_iihme19a.CoachPlan>,
          _isc.getType<_ijamtf7r.CodingCaseResult>,
          _isc.getType<_iz708bvu.CodingChallengeView>,
          _isc.getType<_i4n73mny.CodingRunResult>,
          _isc.getType<_ih6wusla.CodingStatus>,
          _isc.getType<_ibjzjcoi.DashboardData>,
          _isc.getType<_iplfbp5i.DashboardStats>,
          _isc.getType<_ivbrwnxf.HistoryItem>,
          _isc.getType<_iiukodyv.HistoryPage>,
          _isc.getType<_idd2grlg.InterviewConfig>,
          _isc.getType<_i2vig9w8.InterviewSummary>,
          _isc.getType<_ifzlf0aj.InterviewView>,
          _isc.getType<_i8sr7u9h.JobDescriptionAnalysis>,
          _isc.getType<_ihdebs4p.MyProfile>,
          _isc.getType<_i1z9j9vm.NotificationPage>,
          _isc.getType<_i6u6eovr.ProfileUpdateRequest>,
          _isc.getType<_iu4q6uiz.ProgressPoint>,
          _isc.getType<_i1yykhds.QuestionBankItem>,
          _isc.getType<_i521dlcu.QuestionBankPage>,
          _isc.getType<_it35s6ah.ReportItem>,
          _isc.getType<_i4fyhh1g.ReportView>,
          _isc.getType<_i52b4g8y.ResumeView>,
          _isc.getType<_i1tgoznq.ScoreBucket>,
          _isc.getType<_ivq54fxl.SettingsUpdateRequest>,
          _isc.getType<_iolsye6h.SkillInput>,
          _isc.getType<_is7rz342.TopicStat>,
          _isc.getType<_icvu4qwl.AiTask>,
          _isc.getType<_ih7ar1dl.AnalyticsRange>,
          _isc.getType<_ibll8m77.AnswerInputMode>,
          _isc.getType<_icgym6xw.AnswerMode>,
          _isc.getType<_ivdjcbga.ContentSource>,
          _isc.getType<_itkyyl7m.Difficulty>,
          _isc.getType<_iowv47ym.ExecutionMode>,
          _isc.getType<_is783gn9.ExperienceLevel>,
          _isc.getType<_iw5mo7a6.HistorySort>,
          _isc.getType<_i2cc49ku.InterviewType>,
          _isc.getType<_ivjbs79x.NotificationKind>,
          _isc.getType<_i1jwn7ia.QuestionCategory>,
          _isc.getType<_in356scn.RecommendationKind>,
          _isc.getType<_itpjy78q.SessionStatus>,
          _isc.getType<_iw6m0r5b.SubmissionStatus>,
          _isc.getType<_ilc1srru.ThemePreference>,
          _isc.getType<_iez5w9yk.UserRole>,
          _isc.getType<_ix4ig0iz.InterviewAnswer>,
          _isc.getType<_i8k6iyqo.InterviewQuestion>,
          _isc.getType<_ims23fcp.InterviewReport>,
          _isc.getType<_i9n1b78p.InterviewSession>,
          _isc.getType<_i9f3efp3.LearningRecommendation>,
          _isc.getType<_idrwckqi.QuestionBank>,
          _isc.getType<_ifzpz3mv.ResumeAnalysis>,
          _isc.getType<_i4uu234l.ResumeRecord>,
          _isc.getType<_iy88a0nt.UserSettings>,
          _isc.getType<_i1llxlg0.UserSkill>,
          _isc.getType<_ipk33df5.ActivityLog?>,
          _isc.getType<_itd65fk1.AiUsageLog?>,
          _isc.getType<_iqj9lmlw.AnswerEvaluation?>,
          _isc.getType<_ip1vhxmg.AppNotification?>,
          _isc.getType<_immb77v6.AppUserProfile?>,
          _isc.getType<_ikuv4l70.BookmarkedQuestion?>,
          _isc.getType<_iwux8vo8.CodingChallenge?>,
          _isc.getType<_ikbze85c.CodingSubmission?>,
          _isc.getType<_ioauwl34.CodingTestCase?>,
          _isc.getType<_ib5dqv9v.AccountInfo?>,
          _isc.getType<_i8pa7jax.ActivityItem?>,
          _isc.getType<_i7kjma8y.AdminOverview?>,
          _isc.getType<_imkeosyn.AdminReportPage?>,
          _isc.getType<_it8jc2t6.AdminReportRow?>,
          _isc.getType<_i7f2lxcn.AdminUserPage?>,
          _isc.getType<_it7ijy4z.AdminUserRow?>,
          _isc.getType<_i8gebmi8.AiStatus?>,
          _isc.getType<_i5bxlsqe.AnalyticsData?>,
          _isc.getType<_i2bomax4.AppException?>,
          _isc.getType<_iihme19a.CoachPlan?>,
          _isc.getType<_ijamtf7r.CodingCaseResult?>,
          _isc.getType<_iz708bvu.CodingChallengeView?>,
          _isc.getType<_i4n73mny.CodingRunResult?>,
          _isc.getType<_ih6wusla.CodingStatus?>,
          _isc.getType<_ibjzjcoi.DashboardData?>,
          _isc.getType<_iplfbp5i.DashboardStats?>,
          _isc.getType<_ivbrwnxf.HistoryItem?>,
          _isc.getType<_iiukodyv.HistoryPage?>,
          _isc.getType<_idd2grlg.InterviewConfig?>,
          _isc.getType<_i2vig9w8.InterviewSummary?>,
          _isc.getType<_ifzlf0aj.InterviewView?>,
          _isc.getType<_i8sr7u9h.JobDescriptionAnalysis?>,
          _isc.getType<_ihdebs4p.MyProfile?>,
          _isc.getType<_i1z9j9vm.NotificationPage?>,
          _isc.getType<_i6u6eovr.ProfileUpdateRequest?>,
          _isc.getType<_iu4q6uiz.ProgressPoint?>,
          _isc.getType<_i1yykhds.QuestionBankItem?>,
          _isc.getType<_i521dlcu.QuestionBankPage?>,
          _isc.getType<_it35s6ah.ReportItem?>,
          _isc.getType<_i4fyhh1g.ReportView?>,
          _isc.getType<_i52b4g8y.ResumeView?>,
          _isc.getType<_i1tgoznq.ScoreBucket?>,
          _isc.getType<_ivq54fxl.SettingsUpdateRequest?>,
          _isc.getType<_iolsye6h.SkillInput?>,
          _isc.getType<_is7rz342.TopicStat?>,
          _isc.getType<_icvu4qwl.AiTask?>,
          _isc.getType<_ih7ar1dl.AnalyticsRange?>,
          _isc.getType<_ibll8m77.AnswerInputMode?>,
          _isc.getType<_icgym6xw.AnswerMode?>,
          _isc.getType<_ivdjcbga.ContentSource?>,
          _isc.getType<_itkyyl7m.Difficulty?>,
          _isc.getType<_iowv47ym.ExecutionMode?>,
          _isc.getType<_is783gn9.ExperienceLevel?>,
          _isc.getType<_iw5mo7a6.HistorySort?>,
          _isc.getType<_i2cc49ku.InterviewType?>,
          _isc.getType<_ivjbs79x.NotificationKind?>,
          _isc.getType<_i1jwn7ia.QuestionCategory?>,
          _isc.getType<_in356scn.RecommendationKind?>,
          _isc.getType<_itpjy78q.SessionStatus?>,
          _isc.getType<_iw6m0r5b.SubmissionStatus?>,
          _isc.getType<_ilc1srru.ThemePreference?>,
          _isc.getType<_iez5w9yk.UserRole?>,
          _isc.getType<_ix4ig0iz.InterviewAnswer?>,
          _isc.getType<_i8k6iyqo.InterviewQuestion?>,
          _isc.getType<_ims23fcp.InterviewReport?>,
          _isc.getType<_i9n1b78p.InterviewSession?>,
          _isc.getType<_i9f3efp3.LearningRecommendation?>,
          _isc.getType<_idrwckqi.QuestionBank?>,
          _isc.getType<_ifzpz3mv.ResumeAnalysis?>,
          _isc.getType<_i4uu234l.ResumeRecord?>,
          _isc.getType<_iy88a0nt.UserSettings?>,
          _isc.getType<_i1llxlg0.UserSkill?>,
          _isc.getType<List<String>>,
          _isc.getType<Map<String, String>>,
          _isc.getType<List<_ioauwl34.CodingTestCase>>,
          _isc.getType<Map<String, int>>,
          _isc.getType<List<_it8jc2t6.AdminReportRow>>,
          _isc.getType<List<_it7ijy4z.AdminUserRow>>,
          _isc.getType<List<_iu4q6uiz.ProgressPoint>>,
          _isc.getType<List<_i1tgoznq.ScoreBucket>>,
          _isc.getType<List<_is7rz342.TopicStat>>,
          _isc.getType<Map<String, double>>,
          _isc.getType<List<_i9f3efp3.LearningRecommendation>>,
          _isc.getType<List<_i1yykhds.QuestionBankItem>>,
          _isc.getType<List<_ijamtf7r.CodingCaseResult>>,
          _isc.getType<List<_i2vig9w8.InterviewSummary>>,
          _isc.getType<List<_i8pa7jax.ActivityItem>>,
          _isc.getType<List<_ivbrwnxf.HistoryItem>>,
          _isc.getType<List<_i8k6iyqo.InterviewQuestion>>,
          _isc.getType<List<_ix4ig0iz.InterviewAnswer>>,
          _isc.getType<List<_i1llxlg0.UserSkill>>,
          _isc.getType<List<_ip1vhxmg.AppNotification>>,
          _isc.getType<List<_it35s6ah.ReportItem>>,
          _isc.getType<List<int>>,
          _isc.getType<List<_ies65r9q.CodingChallengeView>>,
          _isc.getType<List<_ienyizlh.CodingSubmission>>,
          _isc.getType<List<_icjsbyu4.UserSkill>>,
          _isc.getType<List<_ipibeue6.SkillInput>>,
          _isc.getType<List<_iapg5egq.QuestionBank>>,
          _isc.getType<List<_i2laoxwu.ResumeView>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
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

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _isc.getType<_ipk33df5.ActivityLog?>()) {
      return (data != null ? _ipk33df5.ActivityLog.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_itd65fk1.AiUsageLog?>()) {
      return (data != null ? _itd65fk1.AiUsageLog.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqj9lmlw.AnswerEvaluation?>()) {
      return (data != null ? _iqj9lmlw.AnswerEvaluation.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ip1vhxmg.AppNotification?>()) {
      return (data != null ? _ip1vhxmg.AppNotification.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_immb77v6.AppUserProfile?>()) {
      return (data != null ? _immb77v6.AppUserProfile.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ikuv4l70.BookmarkedQuestion?>()) {
      return (data != null ? _ikuv4l70.BookmarkedQuestion.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iwux8vo8.CodingChallenge?>()) {
      return (data != null ? _iwux8vo8.CodingChallenge.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ikbze85c.CodingSubmission?>()) {
      return (data != null ? _ikbze85c.CodingSubmission.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ioauwl34.CodingTestCase?>()) {
      return (data != null ? _ioauwl34.CodingTestCase.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ib5dqv9v.AccountInfo?>()) {
      return (data != null ? _ib5dqv9v.AccountInfo.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i8pa7jax.ActivityItem?>()) {
      return (data != null ? _i8pa7jax.ActivityItem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i7kjma8y.AdminOverview?>()) {
      return (data != null ? _i7kjma8y.AdminOverview.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_imkeosyn.AdminReportPage?>()) {
      return (data != null ? _imkeosyn.AdminReportPage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_it8jc2t6.AdminReportRow?>()) {
      return (data != null ? _it8jc2t6.AdminReportRow.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i7f2lxcn.AdminUserPage?>()) {
      return (data != null ? _i7f2lxcn.AdminUserPage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_it7ijy4z.AdminUserRow?>()) {
      return (data != null ? _it7ijy4z.AdminUserRow.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i8gebmi8.AiStatus?>()) {
      return (data != null ? _i8gebmi8.AiStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5bxlsqe.AnalyticsData?>()) {
      return (data != null ? _i5bxlsqe.AnalyticsData.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i2bomax4.AppException?>()) {
      return (data != null ? _i2bomax4.AppException.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iihme19a.CoachPlan?>()) {
      return (data != null ? _iihme19a.CoachPlan.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijamtf7r.CodingCaseResult?>()) {
      return (data != null ? _ijamtf7r.CodingCaseResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iz708bvu.CodingChallengeView?>()) {
      return (data != null
              ? _iz708bvu.CodingChallengeView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i4n73mny.CodingRunResult?>()) {
      return (data != null ? _i4n73mny.CodingRunResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ih6wusla.CodingStatus?>()) {
      return (data != null ? _ih6wusla.CodingStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ibjzjcoi.DashboardData?>()) {
      return (data != null ? _ibjzjcoi.DashboardData.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iplfbp5i.DashboardStats?>()) {
      return (data != null ? _iplfbp5i.DashboardStats.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ivbrwnxf.HistoryItem?>()) {
      return (data != null ? _ivbrwnxf.HistoryItem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iiukodyv.HistoryPage?>()) {
      return (data != null ? _iiukodyv.HistoryPage.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_idd2grlg.InterviewConfig?>()) {
      return (data != null ? _idd2grlg.InterviewConfig.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i2vig9w8.InterviewSummary?>()) {
      return (data != null ? _i2vig9w8.InterviewSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ifzlf0aj.InterviewView?>()) {
      return (data != null ? _ifzlf0aj.InterviewView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i8sr7u9h.JobDescriptionAnalysis?>()) {
      return (data != null
              ? _i8sr7u9h.JobDescriptionAnalysis.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ihdebs4p.MyProfile?>()) {
      return (data != null ? _ihdebs4p.MyProfile.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i1z9j9vm.NotificationPage?>()) {
      return (data != null ? _i1z9j9vm.NotificationPage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i6u6eovr.ProfileUpdateRequest?>()) {
      return (data != null
              ? _i6u6eovr.ProfileUpdateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iu4q6uiz.ProgressPoint?>()) {
      return (data != null ? _iu4q6uiz.ProgressPoint.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i1yykhds.QuestionBankItem?>()) {
      return (data != null ? _i1yykhds.QuestionBankItem.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i521dlcu.QuestionBankPage?>()) {
      return (data != null ? _i521dlcu.QuestionBankPage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_it35s6ah.ReportItem?>()) {
      return (data != null ? _it35s6ah.ReportItem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i4fyhh1g.ReportView?>()) {
      return (data != null ? _i4fyhh1g.ReportView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i52b4g8y.ResumeView?>()) {
      return (data != null ? _i52b4g8y.ResumeView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i1tgoznq.ScoreBucket?>()) {
      return (data != null ? _i1tgoznq.ScoreBucket.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ivq54fxl.SettingsUpdateRequest?>()) {
      return (data != null
              ? _ivq54fxl.SettingsUpdateRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iolsye6h.SkillInput?>()) {
      return (data != null ? _iolsye6h.SkillInput.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_is7rz342.TopicStat?>()) {
      return (data != null ? _is7rz342.TopicStat.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_icvu4qwl.AiTask?>()) {
      return (data != null ? _icvu4qwl.AiTask.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ih7ar1dl.AnalyticsRange?>()) {
      return (data != null ? _ih7ar1dl.AnalyticsRange.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ibll8m77.AnswerInputMode?>()) {
      return (data != null ? _ibll8m77.AnswerInputMode.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_icgym6xw.AnswerMode?>()) {
      return (data != null ? _icgym6xw.AnswerMode.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ivdjcbga.ContentSource?>()) {
      return (data != null ? _ivdjcbga.ContentSource.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_itkyyl7m.Difficulty?>()) {
      return (data != null ? _itkyyl7m.Difficulty.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iowv47ym.ExecutionMode?>()) {
      return (data != null ? _iowv47ym.ExecutionMode.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_is783gn9.ExperienceLevel?>()) {
      return (data != null ? _is783gn9.ExperienceLevel.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iw5mo7a6.HistorySort?>()) {
      return (data != null ? _iw5mo7a6.HistorySort.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2cc49ku.InterviewType?>()) {
      return (data != null ? _i2cc49ku.InterviewType.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ivjbs79x.NotificationKind?>()) {
      return (data != null ? _ivjbs79x.NotificationKind.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i1jwn7ia.QuestionCategory?>()) {
      return (data != null ? _i1jwn7ia.QuestionCategory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_in356scn.RecommendationKind?>()) {
      return (data != null ? _in356scn.RecommendationKind.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_itpjy78q.SessionStatus?>()) {
      return (data != null ? _itpjy78q.SessionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iw6m0r5b.SubmissionStatus?>()) {
      return (data != null ? _iw6m0r5b.SubmissionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ilc1srru.ThemePreference?>()) {
      return (data != null ? _ilc1srru.ThemePreference.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iez5w9yk.UserRole?>()) {
      return (data != null ? _iez5w9yk.UserRole.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ix4ig0iz.InterviewAnswer?>()) {
      return (data != null ? _ix4ig0iz.InterviewAnswer.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i8k6iyqo.InterviewQuestion?>()) {
      return (data != null ? _i8k6iyqo.InterviewQuestion.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ims23fcp.InterviewReport?>()) {
      return (data != null ? _ims23fcp.InterviewReport.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i9n1b78p.InterviewSession?>()) {
      return (data != null ? _i9n1b78p.InterviewSession.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i9f3efp3.LearningRecommendation?>()) {
      return (data != null
              ? _i9f3efp3.LearningRecommendation.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_idrwckqi.QuestionBank?>()) {
      return (data != null ? _idrwckqi.QuestionBank.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ifzpz3mv.ResumeAnalysis?>()) {
      return (data != null ? _ifzpz3mv.ResumeAnalysis.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4uu234l.ResumeRecord?>()) {
      return (data != null ? _i4uu234l.ResumeRecord.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iy88a0nt.UserSettings?>()) {
      return (data != null ? _iy88a0nt.UserSettings.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i1llxlg0.UserSkill?>()) {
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
    if (t == List<_ies65r9q.CodingChallengeView>) {
      return (data as List)
              .map((e) => deserialize<_ies65r9q.CodingChallengeView>(e))
              .toList()
          as T;
    }
    if (t == List<_ienyizlh.CodingSubmission>) {
      return (data as List)
              .map((e) => deserialize<_ienyizlh.CodingSubmission>(e))
              .toList()
          as T;
    }
    if (t == List<_icjsbyu4.UserSkill>) {
      return (data as List)
              .map((e) => deserialize<_icjsbyu4.UserSkill>(e))
              .toList()
          as T;
    }
    if (t == List<_ipibeue6.SkillInput>) {
      return (data as List)
              .map((e) => deserialize<_ipibeue6.SkillInput>(e))
              .toList()
          as T;
    }
    if (t == List<_iapg5egq.QuestionBank>) {
      return (data as List)
              .map((e) => deserialize<_iapg5egq.QuestionBank>(e))
              .toList()
          as T;
    }
    if (t == List<_i2laoxwu.ResumeView>) {
      return (data as List)
              .map((e) => deserialize<_i2laoxwu.ResumeView>(e))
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
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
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
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('interviewx', this);
    _iacc.Protocol().registerHostProtocol('interviewx', this);
  }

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
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
