package ar.com.fedpat.metaform.controllers;

import ar.com.fedpat.metaform.entities.Element;
import ar.com.fedpat.metaform.services.ElementService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/elements")
@RequiredArgsConstructor
public class ElementController {

    private final ElementService elementService;


    @GetMapping
    public List<Element> findAll() {
        return elementService.findAll();
    }

}
