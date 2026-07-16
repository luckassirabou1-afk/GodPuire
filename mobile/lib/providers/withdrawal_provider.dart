/// La logique des retraits est répartie entre deux providers, chacun
/// scopé au rôle qui l'utilise :
/// - treasurer_provider.dart : withdrawalHistoryProvider, withdrawalSubmissionProvider
///   (le trésorier crée une demande et consulte son historique)
/// - pastor_provider.dart : pendingWithdrawalsProvider, withdrawalDecisionProvider
///   (le pasteur valide ou rejette une demande)
///
/// Ce fichier ne redéfinit rien (pour éviter tout doublon de provider) :
/// il réexporte simplement les deux, pour qu'un seul import suffise si
/// un écran a besoin des deux côtés à la fois.
export 'treasurer_provider.dart'
    show withdrawalHistoryProvider, withdrawalSubmissionProvider;
export 'pastor_provider.dart'
    show pendingWithdrawalsProvider, withdrawalDecisionProvider;
