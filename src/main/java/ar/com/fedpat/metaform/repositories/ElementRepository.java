package ar.com.fedpat.metaform.repositories;

import ar.com.fedpat.metaform.entities.Element;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ElementRepository extends JpaRepository<Element, Long> {

    List<Element> findByParentIsNull();

}
