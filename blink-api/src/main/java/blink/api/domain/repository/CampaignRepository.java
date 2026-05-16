package blink.api.domain.repository;

import blink.api.domain.model.Campaign;
import io.quarkus.hibernate.orm.panache.PanacheRepository;
import jakarta.enterprise.context.ApplicationScoped;

import java.util.List;

@ApplicationScoped
public class CampaignRepository implements PanacheRepository<Campaign> {

    public List<Campaign> findActiveCampaigns() {
        return find("endDate >= CURRENT_DATE").list();
    }
}
