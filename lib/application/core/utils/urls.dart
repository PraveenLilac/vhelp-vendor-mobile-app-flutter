
import '../../../domain/core/di/env.dart';

class Urls {
  static String baseURL = Env.instance.domainUrl;
  static String apiVersionUrl = '$baseURL/api/';

  static String isPhoneNoAvailableKey = 'isPhoneNoAvailable';

  static var apiUrl = '${Env.instance.domainUrl}/api/';

  static const String tokenRefresh = 'token-refresh';

  static const register = '/register';
  static const updateProfile = '/updateProfile';
  static const login = '/login';
  static const getCoinPacks = '/getCoinPacks';
  static const getLeaderBoard = '/getLeaderboard';
  static const getCoupons = '/getCoupons';
  static const getHelp = '/getHelp';
  static const forgotPassword = '/forgotPassword';
  static const verifyOtp = '/verifyOTP';
  static const deleteProfile = '/deleteProfile';
  static const getYtPostDetails = '/getYouTubeDetails';
  static const saveGiveaways = '/saveGiveaway';
  static const retrieveComments = '/retrieveComments';
  static const getFacebookComments = '/filterYouTubeComments';
  static const saveGiveawayWinners = '/saveGiveawayWinners';
  static const saveCampaign = "/saveCampaigns";
  static const saveCampaignWinners = "/saveCampaignWinners";
  static const saveYoutubeCampaigns = "/saveCampaigns";
  static const saveFacebookCampaigns = "/saveCampaigns";
  static const saveInstagramCampaigns = "/saveCampaigns";
  static const saveTiktokCampaigns = "/saveCampaigns";
  static const getCampaigns = "/getCampaigns";
  static const getYouTubeDetails = '/getYouTubeDetails';
  static const updateCampaigns = '/updateCampaigns';
  static const listMyCampaigns = '/listCampaigns';
  static const getHomeDetails = '/getHomeDetails';
  static const searchCampaigns = '/searchCampaigns';
  static const searchMyCampaigns = '/searchMyCampaigns';
  static const previousGiveaways = '/previousGiveaways';
  static const listTickets = '/listTickets';
  static const giveawayWinners = '/giveawayWinners';
  static const searchGiveaways = '/searchGiveaways';
  static const saveBoostCampaign = '/saveBoostCampaign';
  static const getBoostPreferences = '/getBoostPreferences';
  static const saveReactions = '/saveReactions';
  static const getReactions = '/getReactions';
  static const saveGiveawayWinnerImage = '/saveGiveawayWinnerImage';
  static const saveCampaignWinnerImage = '/saveCampaignWinnerImage';
  static const deleteCampaign = '/deleteMyCampaigns';
  static const filterCampaign = '/filterGetCampaigns';
  static const filterMyCampaign = '/filterListCampaigns';
  static const getPresignedUrl = '/getPresignedUrl';
  static const saveCampaignParticipants = '/saveCampaignParticipants';
  static const checkCampaginParticipants = '/checkCampaignParticipants';
  static const campaignDetailsById = '/campaignDetailsById';
  static const deleteGiveawayById = '/deleteGiveawayById';
  static const getChatMessages = '/getChatMessages';
  static const sendMessage = '/sendMessage';
  static const updateLocation = '/updateLocation';
  static const removeLocation = '/clearLocation';
  static const checkCoinBalance = '/checkCoinBalance';
  static const updateCoinBalance = '/updateCoinBalance';
  static const completeCoinPurchase = '/completeCoinPurchase';
  static const updateOneTimePurchase = '/updateOneTimePurchase';
  static const updateGiveawayRating = '/updateGiveawayRating';
  static const saveCampaignViews = '/saveCampaignViews';
  static const applyCoupon = '/applyCoupon';
  static const getUserDetails = '/getUserDetails';
  static const updateTypingStatus = '/updateTypingStatus';
  static const uploadGiveawayCertificate = '/uploadGiveawayCertificate';
  static const uploadCampaignCertificate = '/uploadCampaignCertificate';
  static const getUserNotifications = '/getUserNotifications';
  static const markAsRead = '/markAsRead';
  static const unlockPreviousGiveaway = '/unlockPreviousGiveaway';
  static const pollPlatform = '/pollPlatform';
  static const listJoinedCampaigns = 'listJoinedCampaigns';

  // uploadGiveawayCertificate
  // Instagram
  static const cacheInstagramDetails = '/cacheInstagramDetails';
  static const getCachedPostDetails = '/getCachedPostDetails';
  static const getCachedCommentDetails = 'getCachedCommentDetails';
  static const getInstagramWinnerImage = 'getInstagramWinnerImage';

  // TikTok
  static const getTiktokDetails = 'getTiktokDetails';
  static const getTiktokComments = 'getTiktokComments';
}
