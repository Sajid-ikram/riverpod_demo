enum KycStatus {
  unknown,
  notStarted,
  initiated,
  incomplete,
  pending,
  pendingReview,
  approved
}

enum FinzAssistant { gettingStarted, chat, faqs, feedback }

enum ResendOtpType {
  mobileSignup,
  mobileStepup,
  email,
}

enum FullStatementType {
  cashback,
  wallet,
}

enum UpdateAmountType {
  dailySpendLimit,
  maxTansactionAmount,
}

enum GoalsType { cashback, savings, finzCoins }

enum CurrentSort {
  popularity,
  ascending,
  descending,
}

enum AlertType {
  restricted,
  internetConnection,
}

enum TopupStatus {
  initial,
  completed,
  failed,
  processing,
  unknown,
}

enum WatchMessageType {
  accountBalance,
  cashbackBalance,
  notifications,
  goals,
}

enum RewardView {
  horizontalCarousel,
  recommended,
}

enum PasscodeUse {
  createPinRootUser,
  login,
  resetPin,
  sessionExpire,
  upgradeToRoot,
  createPinAuthorizedUser,
  changePinEnterOldPin,
  changePinEnterNewPin,
  // createPinBusiness,
  // loginBusiness,
}

enum OtpEmailUse {
  signup,
  forgetPin,
  authorizedUser,
}

enum OtpMobileUse {
  signup,
  stepup,
}

enum CardType {
  primary,
  cashback,
}

enum BalanceType {
  account,
  cashback,
  rewards,
}

enum HttpResponseReturnType {
  body,
  headers,
}

enum SimulatorType {
  deposit,
  purchase,
}
