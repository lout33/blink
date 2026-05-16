package blink.api.rest;

import blink.api.domain.repository.CampaignRepository;
import jakarta.inject.Inject;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;

@Path("/campaigns")
public class CampaignResource {

    private final CampaignRepository campaignRepository;

    @Inject
    public CampaignResource(CampaignRepository campaignRepository) {
        this.campaignRepository = campaignRepository;
    }

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    public Response getCampaigns() {
        var campaigns = campaignRepository.listAll();
        return Response.ok(campaigns).build();
    }

    @GET
    @Path("/active")
    @Produces(MediaType.APPLICATION_JSON)
    public Response getActiveCampaigns() {
        var campaigns = campaignRepository.findActiveCampaigns();
        return Response.ok(campaigns).build();
    }
}
