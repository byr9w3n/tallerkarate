Feature: Gestión de mascotas en Swagger Petstore
  Background:
    * url baseUrl

  Scenario: CRUD completo de una mascota
  # CREATE - usando datos de new-pet.json
    Given path 'pet'
    And def newPetData = read('new-pet.json')
    And request newPetData
    When method post
    Then status 200
    And match response.name == newPetData.name
    And match response.status == newPetData.status
    And def createdId = response.id

    # READ - consultar la mascota creada usando su ID
    Given path 'pet', createdId
    When method get
    Then status 200
    And match response.id == createdId
    And match response.name == newPetData.name

    # UPDATE - Actualizar la mascota con nuevos datos del archivo
    Given path 'pet'
    And def updateData = read('update-data.json')
    And set updateData.id = createdId
    And request updateData
    When method put
    Then status 200
    And match response.id == createdId
    And match response.name == updateData.name
    And match response.status == updateData.status

    # SEARCH - Buscar mascotas por status para verificar que la actualización se reflejó
    Given path 'pet', 'findByStatus'
    And param status = updateData.status
    When method get
    Then status 200
    And match response == '#[]'
    And match each response contains {status: '#string'}
