package ar.com.fedpat.metaform.services;

import ar.com.fedpat.metaform.entities.Element;
import ar.com.fedpat.metaform.repositories.ElementRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ElementService {

    private final ElementRepository elementRepository;

    public List<Element> findAll() {
        return elementRepository.findByParentIsNull();
    }


}
