<p align="center">
  <a href="https://github.com/ArticleNeuf"><img src="profile/banner.png" width="100%" alt="ArticleNeuf"></a>
</p>

<h1 align="center">Manifeste</h1>

<p align="center">
  <em lang="fr">« Chacun a droit au respect de sa vie privée. »</em><br>
  <em>“Everyone has the right to respect for their private life.”</em><br>
  <sub><a href="https://fr.wikipedia.org/wiki/Vie_priv%C3%A9e#France">Article 9 of the French Civil Code</a></sub>
</p>

A film player needs to remember where you stopped. Who else needs to know?

We named ArticleNeuf after the sentence above. Our apps work with some of the most personal things
you own, from the records you play on repeat to the route that starts at your front door.
You can use them without an ArticleNeuf account. We build them without ads or behavioral analytics.

## One paragraph at a time

In French, an *alinéa* is a paragraph. Each app adds one to this collection.

- **Alinéa 01 · [Platine](https://github.com/ArticleNeuf/platine)** — Play music from the DroppedNeedle server you choose. When you listen together, you choose whose listening history gets updated.
- **Alinéa 02 · [Projecteur](https://github.com/ArticleNeuf/projecteur)** — Pick up a film where you left off. Your Jellyfin server remembers the position for each viewer in the session.
- **Alinéa 03 · [Sillage](https://github.com/ArticleNeuf/sillage)** — Bring a ride or a dive straight from your device to your iPhone over Bluetooth. You can keep the whole logbook offline.

[Coulisse](https://github.com/ArticleNeuf/coulisse) is the SwiftUI toolkit behind Platine and Projecteur.
It gives both apps a common way to handle profiles, parental controls and playback.

## Three questions for every feature

**Can it work on your device?** A dive log can travel a few centimetres from a dive computer
to a phone. We want that to be the entire trip unless you decide to share it.

**Who receives a request, and why?** Streaming needs a server. Even a small detail such as a
movie poster can involve a third party. Projecteur can fetch artwork from TMDB and trailer
thumbnails from YouTube. Our demos can fetch media from GitHub. We want those connections
to be easy to find and understand.

**What happens if you decline?** Optional services should stay optional. You can watch your
Jellyfin library without connecting Seerr and sync a ride in Sillage without connecting Strava.

## Check our work

Read the privacy notes for [Platine](https://github.com/ArticleNeuf/platine/blob/main/AppStore/privacy.md#platine--privacy-policy),
[Projecteur](https://github.com/ArticleNeuf/projecteur/blob/main/AppStore/privacy.md#projecteur--privacy-policy)
and [Sillage](https://github.com/ArticleNeuf/sillage/blob/main/AppStore/privacy.md#sillage--privacy-policy).
Each project includes its source and build instructions. If the code and the explanation disagree,
please open an issue in the relevant repository. Leave out personal logs, server addresses and tokens.

## License

ArticleNeuf’s original work in this repository is licensed under the
[GNU Affero General Public License, version 3 only](LICENSE) (`AGPL-3.0-only`).
Third-party material retains its original terms.
