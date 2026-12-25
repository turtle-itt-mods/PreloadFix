@open Vino/Characters/PlayerCharacter.as

@import Mods.PreloadFix.Preloader

@prepatch auto Tick
    if(Lobby::GetLobby().Network == EHazeLobbyNetwork::Local) {
        if(IsCody()) GetPreloader().Tick(DeltaTime);
    } else {
        if(HasControl()) GetPreloader().Tick(DeltaTime);
    }
@end