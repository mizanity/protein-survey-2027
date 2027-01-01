CREATE TABLE survey_responses (
  response_id TEXT PRIMARY KEY,
  idempotency_key TEXT NOT NULL UNIQUE,
  submitted_at TEXT NOT NULL,
  app_version TEXT NOT NULL,
  eligibility_status TEXT NOT NULL,
  consent_status TEXT NOT NULL,
  q1_age_group TEXT NOT NULL,
  q2_location TEXT NOT NULL,
  q4_story_choice TEXT NOT NULL,
  q5_activity_route TEXT NOT NULL,
  q6a_activities TEXT NULL,
  q7a_frequency TEXT NULL,
  q6b_activities TEXT NULL,
  q7b_frequency TEXT NULL,
  q6c_activities TEXT NULL,
  q7c_frequency TEXT NULL,
  q6d_activities TEXT NULL,
  q7d_frequency TEXT NULL,
  q6e_daily_routine TEXT NULL,
  q7e_exercise_freq TEXT NULL,
  q8_snack_occasions TEXT NOT NULL,
  q9_snack_frequency TEXT NOT NULL,
  q10_snack_spending TEXT NOT NULL,
  q11_protein_history TEXT NOT NULL,
  q12a_recent_category TEXT NULL,
  q13a_price_paid TEXT NULL,
  q14a_30d_frequency TEXT NULL,
  q15a_improvement TEXT NULL,
  q12b_prev_category TEXT NULL,
  q13b_stop_reason TEXT NULL,
  q14b_alternative TEXT NULL,
  q12c_barrier TEXT NULL,
  q13c_alternative TEXT NULL,
  q16_concept_appeal TEXT NOT NULL,
  q17_intent_rm7 TEXT NOT NULL,
  q18_max_recurring_price TEXT NOT NULL,
  q19_usage_occasions TEXT NOT NULL,
  q20_biggest_objection TEXT NOT NULL,
  result_archetype TEXT NOT NULL,
  result_supply_experience TEXT NOT NULL,
  result_resource_strategy TEXT NOT NULL,
  result_profile_title TEXT NOT NULL,
  other_text_map TEXT NULL
);

CREATE TABLE panel_opt_ins (
  opt_in_id TEXT PRIMARY KEY,
  submitted_at TEXT NOT NULL,
  first_name TEXT NOT NULL,
  contact_method TEXT NOT NULL,
  contact_value TEXT NOT NULL,
  interested_taste_test INTEGER NOT NULL
);

CREATE INDEX idx_survey_responses_submitted_at
  ON survey_responses (submitted_at);
CREATE INDEX idx_survey_responses_q5_activity_route
  ON survey_responses (q5_activity_route);
CREATE INDEX idx_survey_responses_q11_protein_history
  ON survey_responses (q11_protein_history);
