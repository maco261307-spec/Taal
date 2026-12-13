# Manu AI instellen

De chatknop en chatinterface staan in `index.html`. Voor echte AI-antwoorden en de servercontrole op een chatpauze van 2 minuten moeten onderstaande stappen door een ouder/beheerder worden uitgevoerd.

## 1. Maak de moderatietabel aan
Open Supabase Dashboard → SQL Editor en voer de inhoud van `supabase/manu-chat-setup.sql` uit.

## 2. Installeer en deploy de Edge Function
Gebruik de Supabase CLI in de projectmap:

```bash
supabase functions deploy manu-chat
```

De functie staat in `supabase/functions/manu-chat/index.ts`. JWT-verificatie moet ingeschakeld blijven.

## 3. Stel secrets in bij Supabase
Supabase Dashboard → Edge Functions → Secrets. Voeg toe:
- `OPENAI_API_KEY`: de geheime API-sleutel van de AI-provider.
- `SUPABASE_SERVICE_ROLE_KEY`: de service-role key van dit Supabase-project.

Bewaar deze sleutels uitsluitend in Supabase Secrets. Zet ze nooit in `index.html`, GitHub of een chatbericht. De standaard `SUPABASE_URL` en `SUPABASE_ANON_KEY` zijn beschikbaar als Edge Function-omgevingsvariabelen.

## 4. Test
Log in op TaalManu en open **Chat met Manu** rechtsonder. Test een gewone taalvraag. Test daarna de beleefdheidsregel met een duidelijk beledigend bericht: de server bewaart de blokkade per ingelogde gebruiker en weigert berichten gedurende 120 seconden, ook na vernieuwen van de pagina.

## Belangrijke beperking
De chatpauze geldt per ingelogde account. De woordfilter in deze eerste versie is een eenvoudige basisfilter en kan niet elke belediging of context herkennen. Controleer de werking en breid de moderatie uit voordat de chat voor iedereen wordt opengesteld.
