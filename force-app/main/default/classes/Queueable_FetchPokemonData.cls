public with sharing class Queueable_FetchPokemonData implements Queueable, Database.AllowsCallouts {
  public class PokeApiResponse {
    public Integer count;
    public String next;
    public String previous;
    public List<PokemonResults> results;
  }

  public class PokemonResults {
    public String name;
    public String url;
  }

  public Queueable_FetchPokemonData() {
  }

  public void execute(QueueableContext context) {
    HttpRequest req = new HttpRequest();
    req.setEndpoint('https://pokeapi.co/api/v2/pokemon');
    req.setMethod('GET');
    req.setHeader('Content-Type', 'application/json');

    Http http = new Http();
    HttpResponse res = http.send(req);

    if (res.getStatusCode() == 200 || res.getStatusCode() == 201) {
      System.debug('Pokemon Data Fetched Successfully...');
      // Deserialize JSON into Apex object
      PokeApiResponse data = (PokeApiResponse) JSON.deserialize(
        res.getBody(),
        PokeApiResponse.class
      );

      System.debug('Count: ' + data.count);
      System.debug('First Pokémon: ' + data.results[0].name);
    }
  }
}
